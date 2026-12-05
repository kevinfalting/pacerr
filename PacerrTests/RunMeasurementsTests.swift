import CoreLocation
@testable import PacerrCore
import XCTest

final class RunMeasurementsTests: XCTestCase {
    private let start = Date(timeIntervalSinceReferenceDate: 1_000)

    func testLocationAccessRequiresServicesAuthorizationAndFullAccuracy() {
        XCTAssertEqual(
            RunLocationAccess(services: .checking, authorization: .notDetermined, accuracy: .fullAccuracy),
            .checking
        )
        XCTAssertEqual(
            RunLocationAccess(services: .disabled, authorization: .authorizedAlways, accuracy: .fullAccuracy),
            .servicesOff
        )
        XCTAssertEqual(
            RunLocationAccess(services: .enabled, authorization: .notDetermined, accuracy: .fullAccuracy),
            .undecided
        )
        XCTAssertEqual(
            RunLocationAccess(services: .enabled, authorization: .denied, accuracy: .fullAccuracy),
            .denied
        )
        XCTAssertEqual(
            RunLocationAccess(services: .enabled, authorization: .restricted, accuracy: .fullAccuracy),
            .restricted
        )
        XCTAssertEqual(
            RunLocationAccess(services: .enabled, authorization: .authorizedAlways, accuracy: .reducedAccuracy),
            .approximate
        )
        XCTAssertEqual(
            RunLocationAccess(services: .enabled, authorization: .authorizedAlways, accuracy: .fullAccuracy),
            .precise
        )
    }

    func testDelayedColdStartUsesTheFirstSegmentTimestamps() throws {
        var run = RunMeasurements(startedAt: start)
        let first = fix(at: 30, longitude: 0)
        let second = fix(at: 38, longitude: 0.0002)
        let target = 8 * PaceMath.metersPerMile / second.distance(from: first)

        XCTAssertEqual(record(first, in: &run, deliveredAt: 30, target: target), .baseline)
        XCTAssertNil(run.gapFeet)
        run.withholdPace()
        XCTAssertEqual(record(second, in: &run, deliveredAt: 44, target: target), .segment)
        XCTAssertEqual(try XCTUnwrap(run.gapFeet), 0, accuracy: 0.001)
        XCTAssertEqual(try XCTUnwrap(run.averagePace(elapsedSeconds: 38)), target, accuracy: 0.001)
    }

    func testRejectsPreStartAndLowQualityFixesWithoutSeedingTheRun() {
        var run = RunMeasurements(startedAt: start)

        XCTAssertEqual(record(fix(at: -1, longitude: 0), in: &run, deliveredAt: 0), .rejected)
        XCTAssertEqual(record(fix(at: 1, longitude: 0), in: &run, deliveredAt: 12), .rejected)
        XCTAssertEqual(record(fix(at: 12, longitude: 0, accuracy: 31), in: &run, deliveredAt: 12), .rejected)
        XCTAssertEqual(record(fix(at: 12, longitude: 0), in: &run, deliveredAt: 12), .baseline)
        XCTAssertEqual(run.distanceMeters, 0)
        XCTAssertNil(run.gapFeet)
        XCTAssertNil(run.averagePace(elapsedSeconds: 13))
    }

    func testBatchedFixesDiscardInvalidIntervalAndOutOfOrderSamples() throws {
        var run = RunMeasurements(startedAt: start)
        let first = fix(at: 1, longitude: 0)
        let baseline = fix(at: 12, longitude: 0.001)
        let second = fix(at: 13, longitude: 0.00103)
        let target = PaceMath.metersPerMile / second.distance(from: baseline)
        XCTAssertEqual(record(first, in: &run, deliveredAt: 1), .baseline)

        XCTAssertEqual(record(baseline, in: &run, deliveredAt: 15, target: target), .baseline)
        XCTAssertEqual(record(first, in: &run, deliveredAt: 15, target: target), .rejected)
        XCTAssertEqual(record(second, in: &run, deliveredAt: 15, target: target), .segment)
        XCTAssertEqual(run.distanceMeters, second.distance(from: baseline), accuracy: 0.001)
        XCTAssertEqual(try XCTUnwrap(run.gapFeet), 0, accuracy: 0.001)
    }

    func testPermissionInterruptionPreservesPaceOriginAndRejectsQueuedFixes() throws {
        var run = RunMeasurements(startedAt: start)
        let first = fix(at: 1, longitude: 0)
        let second = fix(at: 2, longitude: 0.00003)
        XCTAssertEqual(record(first, in: &run, deliveredAt: 1), .baseline)
        XCTAssertEqual(record(second, in: &run, deliveredAt: 2), .segment)
        let distanceBeforeInterruption = run.distanceMeters

        run.discardBaseline()
        XCTAssertNil(run.gapFeet)
        XCTAssertEqual(record(fix(at: 4, longitude: 0.00006), in: &run, deliveredAt: 5, boundary: 5), .rejected)
        let restored = fix(at: 5, longitude: 0.001)
        XCTAssertEqual(record(restored, in: &run, deliveredAt: 5, boundary: 5), .baseline)
        XCTAssertEqual(run.distanceMeters, distanceBeforeInterruption)
        let next = fix(at: 6, longitude: 0.00103)
        XCTAssertEqual(record(next, in: &run, deliveredAt: 6, boundary: 5), .segment)
        let expectedDistance = distanceBeforeInterruption + next.distance(from: restored)
        XCTAssertEqual(run.distanceMeters, expectedDistance, accuracy: 0.001)
        let average = 5 * PaceMath.metersPerMile / expectedDistance
        XCTAssertEqual(try XCTUnwrap(run.averagePace(elapsedSeconds: 6)), average, accuracy: 0.001)

        let nextRun = RunMeasurements(startedAt: start.addingTimeInterval(7))
        XCTAssertEqual(nextRun.distanceMeters, 0)
        XCTAssertNil(nextRun.gapFeet)
        XCTAssertNil(nextRun.averagePace(elapsedSeconds: 0))
    }

    private func record(
        _ fix: CLLocation,
        in run: inout RunMeasurements,
        deliveredAt delivery: TimeInterval,
        target: Double = 600,
        boundary: TimeInterval = 0
    ) -> RunMeasurements.FixResult {
        run.record(
            fix,
            receivedAt: start.addingTimeInterval(delivery),
            earliestFix: start.addingTimeInterval(boundary),
            targetSecondsPerMile: target
        )
    }

    private func fix(at offset: TimeInterval, longitude: Double, accuracy: Double = 5) -> CLLocation {
        CLLocation(
            coordinate: CLLocationCoordinate2D(latitude: 0, longitude: longitude),
            altitude: 0,
            horizontalAccuracy: accuracy,
            verticalAccuracy: 0,
            timestamp: start.addingTimeInterval(offset)
        )
    }
}
