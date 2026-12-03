@preconcurrency import CoreLocation
import Foundation

@MainActor
final class RunTracker: NSObject, ObservableObject, @preconcurrency CLLocationManagerDelegate {
    @Published private(set) var authorization: CLAuthorizationStatus
    @Published private(set) var distanceMeters: Double = 0
    @Published private(set) var elapsedSeconds: TimeInterval = 0
    @Published private(set) var displayedGapFeet: Double = 0
    @Published private(set) var isRunning = false
    @Published private(set) var hasReliableLocation = false
    @Published private(set) var locationMessage: String?
    @Published private(set) var completedSummary: RunSummary?

    private let manager = CLLocationManager()
    private(set) var target: RateTarget?
    private var pendingStart = false
    private var startInstant: ContinuousClock.Instant?
    private static let deniedMessage = "Location access is off. Enable it in Settings to track a run."
    private static let waitingMessage = "Waiting for an accurate GPS signal to calculate pace feedback."
    private var startDate: Date?
    private var timer: Timer?
    private var previousLocation: CLLocation?
    private var gapHistory: [Double] = []

    override init() {
        authorization = manager.authorizationStatus
        super.init()
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyBest
        manager.distanceFilter = kCLDistanceFilterNone
        manager.activityType = .fitness
        manager.pausesLocationUpdatesAutomatically = false
    }

    func start(target: RateTarget) {
        guard !isRunning, !pendingStart else {
            return
        }
        self.target = target
        completedSummary = nil
        distanceMeters = 0
        elapsedSeconds = 0
        displayedGapFeet = 0
        gapHistory.removeAll()
        previousLocation = nil

        switch manager.authorizationStatus {
        case .authorizedAlways, .authorizedWhenInUse:
            beginRun()
        case .notDetermined:
            pendingStart = true
            locationMessage = "Allow location access to measure your run and pace gap."
            manager.requestWhenInUseAuthorization()
        case .denied, .restricted:
            locationMessage = Self.deniedMessage
        @unknown default:
            locationMessage = "Location is unavailable. Check Location Services and try again."
        }
    }

    func end() {
        guard isRunning, let target else {
            return
        }
        timer?.invalidate()
        timer = nil
        updateElapsedTime()
        manager.stopUpdatingLocation()
        manager.allowsBackgroundLocationUpdates = false
        startDate = nil
        startInstant = nil
        locationMessage = nil
        isRunning = false
        let avg = PaceMath.paceSecondsPerMile(elapsedSeconds: elapsedSeconds, distanceMeters: distanceMeters)
        completedSummary = RunSummary(
            distanceMeters: distanceMeters,
            elapsedSeconds: elapsedSeconds,
            averagePaceSecondsPerMile: avg,
            target: target
        )
    }

    func clearSummary() {
        completedSummary = nil
    }

    private func beginRun() {
        guard !isRunning else {
            return
        }
        startDate = Date()
        startInstant = .now
        isRunning = true
        invalidateFix(message: Self.waitingMessage)
        manager.allowsBackgroundLocationUpdates = true
        manager.showsBackgroundLocationIndicator = true
        manager.startUpdatingLocation()
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { [weak self] _ in
            Task { @MainActor in self?.tick() }
        }
    }

    private func updateElapsedTime() {
        guard let startInstant else {
            return
        }
        let elapsed = startInstant.duration(to: .now).components
        elapsedSeconds = Double(elapsed.seconds) + Double(elapsed.attoseconds) / 1e18
    }

    private func tick() {
        guard isRunning else {
            return
        }
        updateElapsedTime()
        if let previousLocation, -previousLocation.timestamp.timeIntervalSinceNow > RunLocationQuality.maximumFixAge {
            invalidateFix(message: Self.waitingMessage)
        }
        if hasReliableLocation {
            updateGap()
        }
    }

    private func updateGap() {
        guard let target else {
            return
        }
        let gap = PaceMath.gapFeet(
            targetSecondsPerMile: target.secondsPerMile,
            elapsedSeconds: elapsedSeconds,
            distanceMeters: distanceMeters
        )
        gapHistory.append(gap)
        if gapHistory.count > 5 {
            gapHistory.removeFirst()
        }
        displayedGapFeet = PaceMath.smoothedGap(gapHistory) ?? gap
    }

    private func invalidateFix(message: String) {
        previousLocation = nil
        gapHistory.removeAll()
        hasReliableLocation = false
        locationMessage = message
    }

    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        authorization = manager.authorizationStatus
        switch authorization {
        case .authorizedAlways, .authorizedWhenInUse:
            if pendingStart {
                pendingStart = false
                beginRun()
            } else if !isRunning {
                locationMessage = nil
            } else if manager.accuracyAuthorization == .reducedAccuracy {
                invalidateFix(message: "Enable Precise Location in Settings for reliable pace feedback.")
            }
        case .denied, .restricted:
            pendingStart = false
            if isRunning {
                invalidateFix(message: Self.deniedMessage)
            } else {
                locationMessage = Self.deniedMessage
            }
        default:
            break
        }
    }

    func locationManager(_: CLLocationManager, didFailWithError error: Error) {
        guard isRunning else {
            return
        }
        let message = (error as? CLError)?.code == .denied
            ? Self.deniedMessage : "GPS is unavailable. Move to an open area for reliable pace feedback."
        invalidateFix(message: message)
    }

    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let startDate, isRunning else {
            return
        }
        guard manager.accuracyAuthorization == .fullAccuracy else {
            invalidateFix(message: "Enable Precise Location in Settings for reliable pace feedback.")
            return
        }

        for location in locations {
            let age = -location.timestamp.timeIntervalSinceNow
            guard location.timestamp >= startDate,
                  RunLocationQuality.acceptsFix(age: age, horizontalAccuracy: location.horizontalAccuracy),
                  CLLocationCoordinate2DIsValid(location.coordinate)
            else {
                continue
            }
            guard let previousLocation else {
                previousLocation = location
                continue
            }
            let interval = location.timestamp.timeIntervalSince(previousLocation.timestamp)
            guard interval > 0 else {
                continue
            }
            if interval > RunLocationQuality.maximumFixAge {
                invalidateFix(message: Self.waitingMessage)
                self.previousLocation = location
                continue
            }
            let segment = location.distance(from: previousLocation)
            guard RunLocationQuality.acceptsSegment(meters: segment, seconds: interval) else {
                continue
            }
            distanceMeters += segment
            self.previousLocation = location
            if !hasReliableLocation {
                updateElapsedTime()
                updateGap()
                hasReliableLocation = true
                locationMessage = nil
            }
        }
    }
}

struct RunSummary {
    let distanceMeters: Double
    let elapsedSeconds: TimeInterval
    let averagePaceSecondsPerMile: Double?
    let target: RateTarget
}
