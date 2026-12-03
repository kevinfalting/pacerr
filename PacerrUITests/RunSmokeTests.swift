import XCTest

final class RunSmokeTests: XCTestCase {
    @MainActor
    func testFirstRunRequestsLocationAndShowsSummary() {
        continueAfterFailure = false
        let app = XCUIApplication()
        app.resetAuthorizationStatus(for: .location)
        app.launch()

        let start = app.buttons["Start Run"]
        XCTAssertTrue(start.waitForExistence(timeout: 60))
        if !start.isHittable {
            app.swipeUp()
        }
        start.tap()

        let springboard = XCUIApplication(bundleIdentifier: "com.apple.springboard")
        let allowLocation = springboard.buttons["Allow While Using App"]
        XCTAssertTrue(allowLocation.waitForExistence(timeout: 60), "Pacerr should request location on the first run.")
        allowLocation.tap()

        let end = app.buttons["End Run"]
        XCTAssertTrue(end.waitForExistence(timeout: 30))
        XCTAssertTrue(app.staticTexts["FEET"].waitForExistence(timeout: 40))
        end.tap()

        XCTAssertTrue(app.staticTexts["Run complete"].waitForExistence(timeout: 10))
        XCTAssertTrue(app.staticTexts["Distance"].exists)
        XCTAssertTrue(app.staticTexts["Elapsed time"].exists)
        app.buttons["Done"].tap()
        XCTAssertTrue(start.waitForExistence(timeout: 10))
    }
}
