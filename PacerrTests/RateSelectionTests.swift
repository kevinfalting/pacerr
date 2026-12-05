@testable import PacerrCore
import XCTest

final class RateSelectionTests: XCTestCase {
    func testSwitchesUseOriginalReferenceUntilAnActualWheelEdit() throws {
        let original = try XCTUnwrap(RateTarget(format: .minutesPerMile, amount: 541))
        var selection = RateSelection(target: original, referenceSecondsPerMile: original.secondsPerMile)
        let speed = RateFormat(direction: .speed, distance: .miles, time: .hours)
        let pacePerFoot = RateFormat(direction: .pace, distance: .feet, time: .seconds)
        for _ in 0 ..< 3 {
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

    func testMigratingSavedFormatRestoresDisplayedTargetAndConversionReference() throws {
        let name = "PacerrTests.\(UUID())"
        let defaults = try XCTUnwrap(UserDefaults(suiteName: name))
        defer { defaults.removePersistentDomain(forName: name) }

        let metric = RateFormat(direction: .pace, distance: .kilometers, time: .minutes)
        let original = 485.0
        let rounded = try XCTUnwrap(RateTarget(format: metric, reference: original))
        let selection = RateSelection(target: rounded, referenceSecondsPerMile: original)
        try defaults.set(JSONEncoder().encode(selection), forKey: "targetRateSelection")

        let reopened = try XCTUnwrap(UserDefaults(suiteName: name))
        let restored = AppSettings.load(from: reopened, locale: Locale(identifier: "en_US")).rateSelection
        XCTAssertEqual(restored.target.amount, 301)
        XCTAssertEqual(restored, selection)
        XCTAssertEqual(RateFormat.minutesPerMile.amount(forSecondsPerMile: restored.referenceSecondsPerMile), 485)
    }

    func testLegacyTargetKeepsItsOriginalFormatOnMetricDevice() throws {
        let name = "PacerrTests.\(UUID())"
        let defaults = try XCTUnwrap(UserDefaults(suiteName: name))
        defer { defaults.removePersistentDomain(forName: name) }
        defaults.set(485.0, forKey: "targetPaceSecondsPerMile")

        let restored = AppSettings.load(from: defaults, locale: Locale(identifier: "fr_FR")).rateSelection
        XCTAssertEqual(restored.target.format, .minutesPerMile)
        XCTAssertEqual(restored.target.amount, 485)
        XCTAssertEqual(restored.target.secondsPerMile, 485)
    }

    func testFirstUseStartsInPaceModeAtTenMinutesPerMileInDeviceUnits() throws {
        let name = "PacerrTests.\(UUID())"
        let defaults = try XCTUnwrap(UserDefaults(suiteName: name))
        defer { defaults.removePersistentDomain(forName: name) }

        struct LocaleExpectation {
            let identifier: String
            let distance: RateDistance
            let amount: Int
            let text: String
        }

        let cases = [
            LocaleExpectation(identifier: "en_US", distance: .miles, amount: 600, text: "10:00/mi"),
            LocaleExpectation(identifier: "en_GB", distance: .miles, amount: 600, text: "10:00/mi"),
            LocaleExpectation(identifier: "fr_FR", distance: .kilometers, amount: 373, text: "6:13/km"),
            LocaleExpectation(identifier: "en-US-u-ms-metric", distance: .kilometers, amount: 373, text: "6:13/km"),
        ]
        for expected in cases {
            let locale = Locale(identifier: expected.identifier)
            let selection = AppSettings.load(from: defaults, locale: locale).rateSelection
            XCTAssertEqual(
                selection.target.format,
                RateFormat(direction: .pace, distance: expected.distance, time: .minutes)
            )
            XCTAssertEqual(selection.target.amount, expected.amount)
            XCTAssertEqual(selection.target.format.text(for: expected.amount, locale: locale), expected.text)
            XCTAssertEqual(selection.referenceSecondsPerMile, 600)
        }
    }

    func testSavedOutOfRangeTargetMigratesToSelectableSpeed() throws {
        let name = "PacerrTests.\(UUID())"
        let defaults = try XCTUnwrap(UserDefaults(suiteName: name))
        defer { defaults.removePersistentDomain(forName: name) }

        let milesPerSecond = RateFormat(direction: .speed, distance: .miles, time: .seconds)
        let oldTarget = try XCTUnwrap(RateTarget(format: milesPerSecond, amount: 1))
        let oldSelection = RateSelection(target: oldTarget, referenceSecondsPerMile: oldTarget.secondsPerMile)
        try defaults.set(JSONEncoder().encode(oldSelection), forKey: "targetRateSelection")

        let restored = AppSettings.load(from: defaults).rateSelection
        XCTAssertEqual(restored.target.format.time, .hours)
        XCTAssertEqual(restored.target.amount, 30)
        XCTAssertEqual(restored.referenceSecondsPerMile, 120)
    }
}
