import Foundation

enum PaceMath {
    static let metersPerMile = 1_609.344
    static let feetPerMeter = 3.28084

    static func parseTarget(minutes: String, seconds: String) -> Double? {
        guard let minutes = Int(minutes), (0...99).contains(minutes),
              let seconds = Int(seconds), (0...59).contains(seconds) else { return nil }
        let total = minutes * 60 + seconds
        return total > 0 ? Double(total) : nil
    }

    static func gapFeet(targetSecondsPerMile: Double, elapsedSeconds: TimeInterval, distanceMeters: Double) -> Double {
        guard targetSecondsPerMile > 0, elapsedSeconds >= 0, distanceMeters >= 0 else { return 0 }
        let expectedMeters = elapsedSeconds / targetSecondsPerMile * metersPerMile
        return (distanceMeters - expectedMeters) * feetPerMeter
    }

    static func paceSecondsPerMile(elapsedSeconds: TimeInterval, distanceMeters: Double) -> Double? {
        guard distanceMeters > 0 else { return nil }
        return elapsedSeconds / (distanceMeters / metersPerMile)
    }

    static func smoothedGap(_ samples: [Double], windowSize: Int = 5) -> Double? {
        guard windowSize > 0, !samples.isEmpty else { return nil }
        let window = samples.suffix(windowSize)
        return window.reduce(0, +) / Double(window.count)
    }
}

enum RunLocationQuality {
    static let maximumFixAge: TimeInterval = 10

    static func acceptsFix(age: TimeInterval, horizontalAccuracy: Double) -> Bool {
        (-1...maximumFixAge).contains(age) && (0...30).contains(horizontalAccuracy)
    }

    static func acceptsSegment(meters: Double, seconds: TimeInterval) -> Bool {
        seconds > 0 && seconds <= maximumFixAge &&
            (0...75).contains(meters) && meters / seconds <= 12
    }
}
