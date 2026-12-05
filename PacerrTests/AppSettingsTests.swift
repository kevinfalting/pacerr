@testable import PacerrCore
import XCTest

final class AppSettingsTests: XCTestCase {
    private let imperial = Locale(identifier: "en_US")
    private let metric = Locale(identifier: "fr_FR")

    func testNewInstallDefaultsFollowMeasurementSystem() throws {
        try withDefaults { defaults, _ in
            let metricSettings = AppSettings.load(from: defaults, locale: metric)
            XCTAssertEqual(metricSettings.distanceUnit, .kilometers)
            XCTAssertEqual(metricSettings.gapUnit, .meters)
            XCTAssertEqual(metricSettings.rateSelection.target.amount, 373)

            for locale in [imperial, Locale(identifier: "en_GB")] {
                let settings = AppSettings.load(from: defaults, locale: locale)
                XCTAssertEqual(settings.distanceUnit, .miles)
                XCTAssertEqual(settings.gapUnit, .feet)
                XCTAssertEqual(settings.rateSelection.target.amount, 600)
            }
        }
    }

    func testUpgradeRetainsSavedRateAndPriorDisplayUnits() throws {
        try withDefaults { defaults, _ in
            let format = RateFormat(direction: .speed, distance: .kilometers, time: .hours)
            let target = try XCTUnwrap(RateTarget(format: format, reference: 485))
            let selection = RateSelection(target: target, referenceSecondsPerMile: 485)
            try defaults.set(JSONEncoder().encode(selection), forKey: "targetRateSelection")

            let settings = AppSettings.load(from: defaults, locale: metric)
            XCTAssertEqual(settings.rateSelection, selection)
            XCTAssertEqual(settings.distanceUnit, .miles)
            XCTAssertEqual(settings.gapUnit, .feet)
        }
    }

    func testUpgradeFromOriginalPacePreference() throws {
        try withDefaults { defaults, _ in
            defaults.set(485.0, forKey: "targetPaceSecondsPerMile")
            let settings = AppSettings.load(from: defaults, locale: metric)
            XCTAssertEqual(settings.rateSelection.target.format, .minutesPerMile)
            XCTAssertEqual(settings.rateSelection.target.amount, 485)
            XCTAssertEqual(settings.distanceUnit, .miles)
            XCTAssertEqual(settings.gapUnit, .feet)
        }
    }

    func testRelaunchRestoresAllChoicesAndOriginalWheelReference() throws {
        try withDefaults { defaults, name in
            var settings = AppSettings.load(from: defaults, locale: imperial)
            settings.rateSelection.select(amount: 541, in: .minutesPerMile)
            settings.rateSelection.select(format: RateFormat(direction: .speed, distance: .miles, time: .hours))
            settings.distanceUnit = .miles
            settings.gapUnit = .meters
            settings.save(to: defaults)

            let reopened = try XCTUnwrap(UserDefaults(suiteName: name))
            var restored = AppSettings.load(from: reopened, locale: metric)
            XCTAssertEqual(restored, settings)
            restored.rateSelection.select(format: .minutesPerMile)
            XCTAssertEqual(restored.rateSelection.target.amount, 541)
        }
    }

    private func withDefaults(_ test: (UserDefaults, String) throws -> Void) throws {
        let name = "PacerrTests.\(UUID())"
        let defaults = try XCTUnwrap(UserDefaults(suiteName: name))
        defer { defaults.removePersistentDomain(forName: name) }
        try test(defaults, name)
    }
}
