@preconcurrency import CoreLocation
import Foundation

@MainActor
final class RunTracker: NSObject, ObservableObject {
    @Published private(set) var access: RunLocationAccess = .checking
    @Published private(set) var startupAccess: RunLocationAccess?
    @Published private(set) var canStart = false
    @Published private(set) var readiness: Readiness = .idle
    @Published private(set) var distanceMeters = 0.0
    @Published private(set) var elapsedSeconds: TimeInterval = 0
    @Published private(set) var displayedGapFeet: Double?
    @Published private(set) var isRunning = false
    @Published private(set) var completedSummary: RunSummary?

    enum Readiness: Equatable {
        case idle, searching, ready
    }

    private enum LocationMode {
        case off, preparation, activeRun
    }

    private let manager = CLLocationManager()
    private(set) var target: RateTarget?
    private var mode: LocationMode = .off
    private var isForeground = false
    private var needsForegroundPreparation = false
    private var services: RunLocationAccess.Services = .checking
    private var permissionRequested = false
    private var permissionCheck: Task<Void, Never>?
    private var preparationTimeout: Task<Void, Never>?
    private var timer: Timer?
    private var latestFixAt: Date?
    private var runFixBoundary: Date?
    private var startInstant: ContinuousClock.Instant?
    private var measurements: RunMeasurements?

    override init() {
        super.init()
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyBest
        manager.distanceFilter = kCLDistanceFilterNone
        manager.activityType = .fitness
        manager.pausesLocationUpdatesAutomatically = false
        #if DEBUG
            RunDiagnostics.record("tracker_initialized")
        #endif
    }

    func setForeground(_ foreground: Bool) {
        guard isForeground != foreground else {
            return
        }
        isForeground = foreground
        needsForegroundPreparation = foreground
        if foreground {
            tick()
            checkServices()
        } else {
            canStart = false
            if !isRunning {
                setMode(.off)
            }
        }
    }

    func refreshReadiness() {
        guard canStart, !isRunning, mode == .off else {
            return
        }
        #if DEBUG
            RunDiagnostics.record("refresh_requested")
        #endif
        beginPreparation()
    }

    func start(target: RateTarget) {
        guard canStart, !isRunning, currentAccess == .precise else {
            return
        }

        let now = Date()
        #if DEBUG
            RunDiagnostics.record("run_started readiness=\(readiness)")
        #endif
        self.target = target
        completedSummary = nil
        measurements = RunMeasurements(startedAt: now)
        startInstant = .now
        elapsedSeconds = 0
        distanceMeters = 0
        displayedGapFeet = nil
        latestFixAt = nil
        isRunning = true
        runFixBoundary = now
        setMode(.activeRun)
        updateTimer()
    }

    func end() {
        guard isRunning, let target else {
            return
        }

        tick()
        #if DEBUG
            RunDiagnostics.record("run_ended elapsed_seconds=\(Int(elapsedSeconds))")
        #endif
        completedSummary = RunSummary(
            distanceMeters: distanceMeters,
            elapsedSeconds: elapsedSeconds,
            averagePaceSecondsPerMile: measurements?.averagePace(elapsedSeconds: elapsedSeconds),
            target: target
        )
        measurements = nil
        startInstant = nil
        runFixBoundary = nil
        displayedGapFeet = nil
        isRunning = false
        if isForeground, access == .precise {
            beginPreparation()
        } else {
            setMode(.off)
        }
        updateTimer()
    }

    func clearSummary() {
        completedSummary = nil
    }

    private var currentAccess: RunLocationAccess {
        RunLocationAccess(
            services: services,
            authorization: manager.authorizationStatus,
            accuracy: manager.accuracyAuthorization
        )
    }

    private func checkServices() {
        permissionCheck?.cancel()
        permissionCheck = Task { [weak self] in
            let enabled = await Task.detached { CLLocationManager.locationServicesEnabled() }.value
            guard !Task.isCancelled, let self else {
                return
            }
            services = enabled ? .enabled : .disabled
            updateAccess()
        }
    }

    private func beginPreparation() {
        setMode(.preparation)
        preparationTimeout = Task { [weak self] in
            try? await Task.sleep(for: .seconds(120), tolerance: .zero)
            guard !Task.isCancelled, let self, mode == .preparation else {
                return
            }
            #if DEBUG
                RunDiagnostics.record("preparation_timeout")
            #endif
            setMode(.off)
        }
    }

    private func setMode(_ next: LocationMode) {
        guard mode != next else {
            return
        }
        let wasUpdating = mode != .off
        mode = next
        preparationTimeout?.cancel()
        preparationTimeout = nil

        manager.allowsBackgroundLocationUpdates = next == .activeRun
        manager.showsBackgroundLocationIndicator = next == .activeRun
        if next == .off {
            manager.stopUpdatingLocation()
            latestFixAt = nil
        } else if !wasUpdating {
            manager.startUpdatingLocation()
        }
        refreshReadinessDisplay(at: Date())
        updateTimer()
        #if DEBUG
            RunDiagnostics.record("location_mode state=\(next)")
        #endif
    }

    private func updateTimer() {
        guard isRunning || mode == .preparation else {
            timer?.invalidate()
            timer = nil
            return
        }
        guard timer == nil else {
            return
        }
        let refreshTimer = Timer(timeInterval: 1, repeats: true) { [weak self] timer in
            guard self != nil else {
                timer.invalidate()
                return
            }
            Task { @MainActor in self?.tick() }
        }
        RunLoop.main.add(refreshTimer, forMode: .common)
        timer = refreshTimer
    }

    private func tick() {
        if let startInstant {
            let elapsed = startInstant.duration(to: .now).components
            elapsedSeconds = Double(elapsed.seconds) + Double(elapsed.attoseconds) / 1e18
        }
        refreshReadinessDisplay(at: Date())
        if readiness != .ready, displayedGapFeet != nil {
            measurements?.withholdPace()
            displayedGapFeet = nil
        }
    }

    private func refreshReadinessDisplay(at now: Date) {
        let next: Readiness = if mode == .off {
            .idle
        } else if let latestFixAt, now.timeIntervalSince(latestFixAt) <= RunLocationQuality.maximumFixAge {
            .ready
        } else {
            .searching
        }
        if readiness != next {
            readiness = next
            #if DEBUG
                RunDiagnostics.record("gps_readiness state=\(next)")
            #endif
        }
    }
}

extension RunTracker: @preconcurrency CLLocationManagerDelegate {
    private func updateAccess() {
        let previous = access
        access = currentAccess
        if isForeground, startupAccess == nil, access != .checking {
            startupAccess = access
        }
        #if DEBUG
            if previous != access {
                RunDiagnostics.record("location_access state=\(access)")
            }
        #endif
        canStart = isForeground && access == .precise
        if manager.authorizationStatus != .notDetermined {
            permissionRequested = false
        }
        if access == .undecided, isForeground, !permissionRequested {
            permissionRequested = true
            #if DEBUG
                RunDiagnostics.record("permission_prompt_requested")
            #endif
            manager.requestWhenInUseAuthorization()
        }
        guard access == .precise else {
            setMode(.off)
            measurements?.discardBaseline()
            displayedGapFeet = nil
            return
        }
        if isRunning {
            if mode == .off {
                runFixBoundary = Date()
                setMode(.activeRun)
            }
        } else if isForeground, mode == .off, needsForegroundPreparation || previous != .precise {
            beginPreparation()
        }
        needsForegroundPreparation = false
    }

    func locationManagerDidChangeAuthorization(_: CLLocationManager) {
        if access == .precise, currentAccess != .precise {
            updateAccess()
        }
        checkServices()
    }

    func locationManager(_: CLLocationManager, didFailWithError error: Error) {
        if (error as? CLError)?.code == .denied {
            if currentAccess != .precise {
                updateAccess()
            }
            checkServices()
        }
    }

    func locationManager(_: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard mode != .off, access == .precise, currentAccess == .precise else {
            return
        }
        let receivedAt = Date()

        switch mode {
        case .off:
            return
        case .preparation:
            for fix in locations where RunMeasurements.isEligible(fix, receivedAt: receivedAt) {
                latestFixAt = max(latestFixAt ?? fix.timestamp, fix.timestamp)
            }
        case .activeRun:
            record(locations, receivedAt: receivedAt)
        }
        refreshReadinessDisplay(at: receivedAt)
    }

    private func record(_ locations: [CLLocation], receivedAt: Date) {
        guard let target, let runFixBoundary, var measurements else {
            return
        }

        if let latestFixAt, receivedAt.timeIntervalSince(latestFixAt) > RunLocationQuality.maximumFixAge {
            measurements.withholdPace()
        }

        for fix in locations {
            #if DEBUG
                let previousDistance = measurements.distanceMeters
            #endif
            switch measurements.record(
                fix,
                receivedAt: receivedAt,
                earliestFix: runFixBoundary,
                targetSecondsPerMile: target.secondsPerMile
            ) {
            case .rejected:
                continue
            case .baseline:
                latestFixAt = fix.timestamp
                #if DEBUG
                    let delay = receivedAt.timeIntervalSince(runFixBoundary)
                    RunDiagnostics.record("run_baseline delay_seconds=\(delay)")
                #endif
            case .segment:
                latestFixAt = fix.timestamp
                #if DEBUG
                    let advanced = measurements.distanceMeters > previousDistance
                    RunDiagnostics.record("run_segment distance_advanced=\(advanced) pace_available=true")
                #endif
            }
        }
        self.measurements = measurements
        distanceMeters = measurements.distanceMeters
        displayedGapFeet = measurements.gapFeet
        tick()
    }
}

struct RunSummary {
    let distanceMeters: Double
    let elapsedSeconds: TimeInterval
    let averagePaceSecondsPerMile: Double?
    let target: RateTarget
}
