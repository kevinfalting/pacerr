import XCTest
@testable import PacerrCore

final class RateSelectionTests: XCTestCase {
    func testSwitchesUseOriginalReferenceUntilAnActualWheelEdit() throws {
        let original = try XCTUnwrap(RateTarget(format: .minutesPerMile, amount: 541))
        var selection = RateSelection(target: original, referenceSecondsPerMile: original.secondsPerMile)
        let speed = RateFormat(direction: .speed, distance: .miles, time: .hours)
        let pacePerFoot = RateFormat(direction: .pace, distance: .feet, time: .seconds)
        for _ in 0..<3 {
            selection.select(format: speed)
            XCTAssertEqual(selection.target.amount, 7)
            XCTAssertEqual(selection.target.secondsPerMile, 3_600.0 / 7, accuracy: 0.000001)
            selection.select(amount: 7, in: speed)
            selection.select(format: pacePerFoot)
            XCTAssertEqual(selection.target.amount, 1)
            selection.select(amount: 5, in: speed)
            selection.select(format: .minutesPerMile)
            XCTAssertEqual(selection.target, original)
        }

        selection.select(format: speed)
        selection.select(amount: 8, in: speed)
        selection.select(format: .minutesPerMile)
        XCTAssertEqual(selection.target.amount, 450)
    }

    func testRelaunchRestoresDisplayedTargetAndConversionReferenceAcrossDeviceChanges() throws {
        let name = "PacerrTests.\(UUID())"
        let defaults = try XCTUnwrap(UserDefaults(suiteName: name))
        defer { defaults.removePersistentDomain(forName: name) }

        let metric = RateFormat(direction: .pace, distance: .kilometers, time: .minutes)
        let original = 485.0
        let rounded = try XCTUnwrap(RateTarget(format: metric, reference: original))
        let selection = RateSelection(target: rounded, referenceSecondsPerMile: original)
        selection.save(to: defaults)

        let reopened = try XCTUnwrap(UserDefaults(suiteName: name))
        let restored = RateSelection.load(from: reopened, locale: Locale(identifier: "en_US"))
        XCTAssertEqual(restored.target.amount, 301)
        XCTAssertEqual(restored, selection)
        XCTAssertEqual(RateFormat.minutesPerMile.amount(forSecondsPerMile: restored.referenceSecondsPerMile), 485)
    }

    func testLegacyTargetKeepsItsOriginalFormatOnMetricDevice() throws {
        let name = "PacerrTests.\(UUID())"
        let defaults = try XCTUnwrap(UserDefaults(suiteName: name))
        defer { defaults.removePersistentDomain(forName: name) }
        defaults.set(485.0, forKey: "targetPaceSecondsPerMile")

        let restored = RateSelection.load(from: defaults, locale: Locale(identifier: "fr_FR"))
        XCTAssertEqual(restored.target.format, .minutesPerMile)
        XCTAssertEqual(restored.target.amount, 485)
        XCTAssertEqual(restored.target.secondsPerMile, 485)
    }

    func testFirstUseStartsInPaceModeAtTenMinutesPerMileInDeviceUnits() throws {
        let name = "PacerrTests.\(UUID())"
        let defaults = try XCTUnwrap(UserDefaults(suiteName: name))
        defer { defaults.removePersistentDomain(forName: name) }

        let cases: [(String, RateDistance, Int, String)] = [
            ("en_US", .miles, 600, "10:00/mi"),
            ("en_GB", .miles, 600, "10:00/mi"),
            ("fr_FR", .kilometers, 373, "6:13/km"),
            ("en-US-u-ms-metric", .kilometers, 373, "6:13/km")
        ]
        for (identifier, distance, amount, text) in cases {
            let locale = Locale(identifier: identifier)
            let selection = RateSelection.load(from: defaults, locale: locale)
            XCTAssertEqual(selection.target.format, RateFormat(direction: .pace, distance: distance, time: .minutes))
            XCTAssertEqual(selection.target.amount, amount)
            XCTAssertEqual(selection.target.format.text(for: amount, locale: locale), text)
            XCTAssertEqual(selection.referenceSecondsPerMile, 600)
        }
    }

    func testSavedOutOfRangeTargetMigratesToSelectableSpeed() throws {
        let name = "PacerrTests.\(UUID())"
        let defaults = try XCTUnwrap(UserDefaults(suiteName: name))
        defer { defaults.removePersistentDomain(forName: name) }

        let milesPerSecond = RateFormat(direction: .speed, distance: .miles, time: .seconds)
        let oldTarget = try XCTUnwrap(RateTarget(format: milesPerSecond, amount: 1))
        RateSelection(target: oldTarget, referenceSecondsPerMile: oldTarget.secondsPerMile).save(to: defaults)

        let restored = RateSelection.load(from: defaults)
        XCTAssertEqual(restored.target.format.time, .hours)
        XCTAssertEqual(restored.target.amount, 30)
        XCTAssertEqual(restored.referenceSecondsPerMile, 120)
    }
}
