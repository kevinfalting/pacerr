import CoreLocation
import Foundation

enum RunLocationAccess: Equatable {
    case checking, undecided, servicesOff, denied, restricted, approximate, precise

    enum Services {
        case checking, disabled, enabled
    }

    init(services: Services, authorization: CLAuthorizationStatus, accuracy: CLAccuracyAuthorization) {
        switch services {
        case .checking:
            self = .checking
            return
        case .disabled:
            self = .servicesOff
            return
        case .enabled:
            break
        }
        switch authorization {
        case .notDetermined:
            self = .undecided
        case .denied:
            self = .denied
        case .restricted:
            self = .restricted
        case .authorizedAlways, .authorizedWhenInUse:
            self = accuracy == .fullAccuracy ? .precise : .approximate
        @unknown default:
            self = .restricted
        }
    }
}

struct RunMeasurements {
    enum FixResult: Equatable {
        case rejected, baseline, segment
    }

    let startedAt: Date
    private(set) var distanceMeters = 0.0
    private(set) var gapFeet: Double?
    private var previousFix: CLLocation?
    private var paceStartedAt: Date?
    private var gapHistory: [Double] = []

    init(startedAt: Date) {
        self.startedAt = startedAt
    }

    static func isEligible(_ fix: CLLocation, receivedAt: Date) -> Bool {
        RunLocationQuality.acceptsFix(
            age: receivedAt.timeIntervalSince(fix.timestamp),
            horizontalAccuracy: fix.horizontalAccuracy
        ) && CLLocationCoordinate2DIsValid(fix.coordinate)
    }

    mutating func record(
        _ fix: CLLocation,
        receivedAt: Date,
        earliestFix: Date,
        targetSecondsPerMile: Double
    ) -> FixResult {
        guard fix.timestamp >= max(startedAt, earliestFix), Self.isEligible(fix, receivedAt: receivedAt) else {
            return .rejected
        }
        guard let previousFix else {
            previousFix = fix
            return .baseline
        }
        let interval = fix.timestamp.timeIntervalSince(previousFix.timestamp)
        guard interval > 0 else {
            return .rejected
        }
        if interval > RunLocationQuality.maximumFixAge {
            withholdPace()
            self.previousFix = fix
            return .baseline
        }
        let meters = fix.distance(from: previousFix)
        guard RunLocationQuality.acceptsSegment(meters: meters, seconds: interval) else {
            return .rejected
        }

        distanceMeters += meters
        self.previousFix = fix
        let paceStart = paceStartedAt ?? previousFix.timestamp
        paceStartedAt = paceStart
        let gap = PaceMath.gapFeet(
            targetSecondsPerMile: targetSecondsPerMile,
            elapsedSeconds: fix.timestamp.timeIntervalSince(paceStart),
            distanceMeters: distanceMeters
        )
        gapHistory.append(gap)
        if gapHistory.count > 5 {
            gapHistory.removeFirst()
        }
        gapFeet = PaceMath.smoothedGap(gapHistory)
        return .segment
    }

    mutating func withholdPace() {
        gapFeet = nil
        gapHistory.removeAll()
    }

    mutating func discardBaseline() {
        previousFix = nil
        withholdPace()
    }

    func averagePace(elapsedSeconds: TimeInterval) -> Double? {
        guard let paceStartedAt else {
            return nil
        }
        let measuredTime = elapsedSeconds - paceStartedAt.timeIntervalSince(startedAt)
        guard measuredTime > 0 else {
            return nil
        }
        return PaceMath.paceSecondsPerMile(elapsedSeconds: measuredTime, distanceMeters: distanceMeters)
    }
}
