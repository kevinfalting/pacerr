@testable import PacerrCore
import XCTest

final class RateFormatTests: XCTestCase {
    func testDeviceDefaultsHonorMeasurementPreferences() {
        let metric = RateFormat(direction: .pace, distance: .kilometers, time: .minutes)
        for identifier in ["en_US", "en_GB"] {
            XCTAssertEqual(
                RateFormat.preferred(hasLegacyTarget: false, locale: Locale(identifier: identifier)),
                .minutesPerMile
            )
        }
        for identifier in ["fr_FR", "en-US-u-ms-metric"] {
            XCTAssertEqual(RateFormat.preferred(hasLegacyTarget: false, locale: Locale(identifier: identifier)), metric)
        }
        XCTAssertEqual(
            RateFormat.preferred(hasLegacyTarget: true, locale: Locale(identifier: "fr_FR")),
            .minutesPerMile
        )
    }

    func testWheelValuesUseDeviceNumberFormatting() {
        let speed = RateFormat(direction: .speed, distance: .kilometers, time: .hours)
        XCTAssertEqual(speed.text(for: 1_200, locale: Locale(identifier: "en_US")), "1,200 km/h")
        XCTAssertEqual(speed.text(for: 1_200, locale: Locale(identifier: "de_DE")), "1.200 km/h")
    }

    func testTenMinuteMileConversionsUseDisplayedTarget() throws {
        let locale = Locale(identifier: "en_US")
        let mph = RateFormat(direction: .speed, distance: .miles, time: .hours)
        let mphAmount = try XCTUnwrap(mph.amount(forSecondsPerMile: 600))
        XCTAssertEqual(mphAmount, 6)
        XCTAssertEqual(mph.text(for: mphAmount, locale: locale), "6 mph")
        XCTAssertEqual(mph.secondsPerMile(for: mphAmount), 600)

        let perKilometer = RateFormat(direction: .pace, distance: .kilometers, time: .minutes)
        let kilometerAmount = try XCTUnwrap(perKilometer.amount(forSecondsPerMile: 600))
        XCTAssertEqual(kilometerAmount, 373)
        XCTAssertEqual(perKilometer.text(for: kilometerAmount, locale: locale), "6:13/km")
        XCTAssertEqual(
            try XCTUnwrap(perKilometer.secondsPerMile(for: kilometerAmount)),
            373 * 1.609344,
            accuracy: 0.000001
        )
    }

    func testAllUnitPairsConvertLegacyEndpointsToPositiveWholeValues() throws {
        for direction in RateDirection.allCases {
            for distance in RateDistance.allCases {
                for time in RateTime.allCases {
                    let format = RateFormat(direction: direction, distance: distance, time: time)
                    for reference in [1.0, 600, 5_999] {
                        let amount = try XCTUnwrap(format.amount(forSecondsPerMile: reference))
                        XCTAssertGreaterThan(amount, 0)
                        let effective = try XCTUnwrap(format.secondsPerMile(for: amount))
                        XCTAssertEqual(format.amount(forSecondsPerMile: effective), amount)
                    }
                }
            }
        }
    }

    func testHalfwayRoundingAndMinimum() {
        let perMile = RateFormat.minutesPerMile
        XCTAssertEqual(perMile.amount(forSecondsPerMile: 512.5), 513)
        let mph = RateFormat(direction: .speed, distance: .miles, time: .hours)
        XCTAssertEqual(mph.amount(forSecondsPerMile: 480), 8)
        let perFoot = RateFormat(direction: .pace, distance: .feet, time: .seconds)
        XCTAssertEqual(perFoot.amount(forSecondsPerMile: 600), 1)
        XCTAssertEqual(perFoot.secondsPerMile(for: 1), 5_280)
        XCTAssertNil(perFoot.secondsPerMile(for: 0))
        XCTAssertNil(perFoot.amount(forSecondsPerMile: .infinity))
        XCTAssertNil(perFoot.amount(forSecondsPerMile: -1))
    }
}
