@testable import PacerrCore
import XCTest

final class RateWheelTests: XCTestCase {
    func testMinuteAndSecondWheelsRespectPacingLimits() throws {
        let target = try XCTUnwrap(RateTarget(format: .minutesPerMile, amount: 600))
        let layout = RateWheelLayout(target: target)
        XCTAssertEqual(layout.components.map(\.name), ["Minutes", "Seconds"])
        XCTAssertEqual(layout.choices(at: 0, amount: 600), 2 ... 120)
        let eightMinutes = layout.amount(afterSelecting: 8, at: 0, current: 600)
        XCTAssertEqual(layout.amount(afterSelecting: 30, at: 1, current: eightMinutes), 510)
        XCTAssertEqual(layout.amount(afterSelecting: 120, at: 0, current: 510), 7_200)
        XCTAssertEqual(layout.choices(at: 1, amount: 7_200), 0 ... 0)
    }

    func testWheelLimitsInEverySupportedFormat() throws {
        for direction in RateDirection.allCases {
            for distance in RateDistance.allCases {
                for time in RateTime.allCases {
                    let format = RateFormat(direction: direction, distance: distance, time: time)
                    guard let range = format.selectableAmounts else {
                        continue
                    }

                    for amount in [range.lowerBound, range.upperBound] {
                        let secondsPerMile = try XCTUnwrap(format.secondsPerMile(for: amount))
                        XCTAssertGreaterThanOrEqual(secondsPerMile, 120 - 1e-6)
                        XCTAssertLessThanOrEqual(secondsPerMile, 7_200 + 1e-6)
                        let target = try XCTUnwrap(RateTarget(format: format, amount: amount))
                        let layout = RateWheelLayout(target: target)
                        for index in layout.components.indices {
                            let value = layout.value(at: index, amount: amount)
                            let choices = layout.choices(at: index, amount: amount)
                            XCTAssertTrue(choices.contains(value))
                            for choice in [choices.lowerBound, choices.upperBound] {
                                XCTAssertTrue(range.contains(layout.amount(
                                    afterSelecting: choice,
                                    at: index,
                                    current: amount
                                )))
                            }
                        }
                    }
                }
            }
        }
    }

    func testSpeedUsesOneWholeNumberWheel() throws {
        let mph = RateFormat(direction: .speed, distance: .miles, time: .hours)
        let mphTarget = try XCTUnwrap(RateTarget(format: mph, amount: 6))
        let layout = RateWheelLayout(target: mphTarget)
        XCTAssertEqual(layout.components.map(\.name), ["Speed"])
        XCTAssertEqual(layout.choices(at: 0, amount: 6), 1 ... 30)
        XCTAssertEqual(layout.amount(afterSelecting: 9, at: 0, current: 6), 9)
        XCTAssertEqual(layout.amount(afterSelecting: 0, at: 0, current: 6), 6)
        XCTAssertEqual(layout.amount(afterSelecting: 31, at: 0, current: 6), 6)

        let feetPerHour = RateFormat(direction: .speed, distance: .feet, time: .hours)
        let feetTarget = try XCTUnwrap(RateTarget(format: feetPerHour, amount: 31_680))
        let feetWheel = RateWheelLayout(target: feetTarget)
        XCTAssertEqual(feetWheel.components.count, 1)
        XCTAssertEqual(feetWheel.choices(at: 0, amount: 31_680), 2_640 ... 158_400)
        XCTAssertEqual(feetWheel.amount(afterSelecting: 31_681, at: 0, current: 31_680), 31_681)
    }

    func testUnsupportedTimePairsFallBackToAnAvailableFormat() {
        let milesPerSecond = RateFormat(direction: .speed, distance: .miles, time: .seconds)
        XCTAssertNil(milesPerSecond.selectableAmounts)
        XCTAssertEqual(milesPerSecond.supportedTimes, [.hours])
        XCTAssertEqual(milesPerSecond.supportedFormat.time, .hours)
    }
}
