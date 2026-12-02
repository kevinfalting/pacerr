import XCTest
@testable import PacerrCore

final class PacerrTests: XCTestCase {
    func testTargetPaceEntry() {
        XCTAssertEqual(PaceMath.parseTarget(minutes: "8", seconds: "05"), 485)
        XCTAssertEqual(PaceMath.parseTarget(minutes: "0", seconds: "45"), 45)
        XCTAssertNil(PaceMath.parseTarget(minutes: "0", seconds: "00"))
        XCTAssertNil(PaceMath.parseTarget(minutes: "8", seconds: "60"))
        XCTAssertNil(PaceMath.parseTarget(minutes: "", seconds: "30"))
        XCTAssertNil(PaceMath.parseTarget(minutes: "999999999999999999999", seconds: "00"))
    }

    func testPaceGapAheadBehindAndOnTarget() {
        let target = 600.0
        let expectedMeters = 600.0 / target * PaceMath.metersPerMile
        XCTAssertEqual(PaceMath.gapFeet(targetSecondsPerMile: target, elapsedSeconds: 600, distanceMeters: expectedMeters + 10), 32.8084, accuracy: 0.01)
        XCTAssertEqual(PaceMath.gapFeet(targetSecondsPerMile: target, elapsedSeconds: 600, distanceMeters: expectedMeters - 10), -32.8084, accuracy: 0.01)
        XCTAssertEqual(PaceMath.gapFeet(targetSecondsPerMile: target, elapsedSeconds: 600, distanceMeters: expectedMeters), 0, accuracy: 0.001)
    }

    func testGPSQualityRejectsBadFixesAndImplausibleSegments() {
        XCTAssertTrue(RunLocationQuality.acceptsFix(age: 1, horizontalAccuracy: 5))
        XCTAssertFalse(RunLocationQuality.acceptsFix(age: 11, horizontalAccuracy: 5))
        XCTAssertFalse(RunLocationQuality.acceptsFix(age: -2, horizontalAccuracy: 5))
        XCTAssertFalse(RunLocationQuality.acceptsFix(age: 1, horizontalAccuracy: -1))
        XCTAssertFalse(RunLocationQuality.acceptsFix(age: 1, horizontalAccuracy: 150))
        XCTAssertTrue(RunLocationQuality.acceptsSegment(meters: 3.5, seconds: 1))
        XCTAssertFalse(RunLocationQuality.acceptsSegment(meters: 40, seconds: 1))
        XCTAssertFalse(RunLocationQuality.acceptsSegment(meters: 50, seconds: 0))
        XCTAssertFalse(RunLocationQuality.acceptsSegment(meters: 50, seconds: 11))
    }

    func testGapSmoothingReducesSingleSampleJumpAndTracksSustainedChange() {
        let baseline = [20.0, 22, 21, 20, 22]
        XCTAssertEqual(PaceMath.smoothedGap(baseline + [100])!, 37, accuracy: 0.001)
        XCTAssertEqual(PaceMath.smoothedGap(baseline + [100, 100, 100, 100, 100])!, 100, accuracy: 0.001)
    }

}
