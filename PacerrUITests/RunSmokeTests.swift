import XCTest

final class RunSmokeTests: XCTestCase {
    @MainActor
    func testFirstRunRequestsLocationAndKeepsMeasurementsWhenSettingsChange() {
        continueAfterFailure = false
        let app = makeApp()
        launchWithFreshLocationDecision(app)
        respondToLocationPrompt("Allow While Using App")
        waitForLabel("GPS ready", on: app.staticTexts["gpsReadiness"], timeout: 30)

        openSettings(app)
        choose("Pace", in: "settings.rateDirection", app: app)
        choose("Kilometers", in: "settings.rateDistance", app: app)
        choose("Minutes", in: "settings.rateTime", app: app)
        choose("Miles", in: "settings.totalDistance", app: app)
        choose("Feet", in: "settings.paceGap", app: app)
        capture("Settings", in: app)
        closeSettings(app)
        XCTAssertEqual(app.staticTexts["targetRate"].label, "6:13/km")
        capture("Setup", in: app)

        startRun(app)
        let elapsed = app.staticTexts["liveElapsed"]
        let gap = app.staticTexts["liveGapUnit"]
        let target = app.staticTexts["liveTarget"]
        waitForLabel("FEET", on: gap, timeout: 40)
        XCTAssertEqual(target.label, "Target 6:13/km")
        waitForNonzeroDistance(in: app, unit: "mi")
        capture("Active Run", in: app)
        let elapsedBeforeSettings = elapsedSeconds(elapsed.value as? String)

        openSettings(app)
        choose("Kilometers", in: "settings.totalDistance", app: app)
        choose("Meters", in: "settings.paceGap", app: app)
        choose("Speed", in: "settings.rateDirection", app: app)
        closeSettings(app)

        waitForLabel("METERS", on: gap, timeout: 15)
        XCTAssertEqual(target.label, "Target ≈9.651 km/h")
        XCTAssertGreaterThan(elapsedSeconds(elapsed.value as? String), elapsedBeforeSettings)
        waitForNonzeroDistance(in: app, unit: "km")
        capture("Active Run Metric", in: app)
        app.buttons["End Run"].tap()

        verifySummaryConversions(in: app)

        waitForLabel("GPS ready", on: app.staticTexts["gpsReadiness"], timeout: 10)
        app.buttons["Done"].tap()
        XCTAssertEqual(app.staticTexts["targetRate"].label, "10 km/h")
        verifyNextRunStartsFromZero(in: app)
        app.terminate()
        app.launch()
        XCTAssertEqual(app.staticTexts["targetRate"].label, "10 km/h")
        openSettings(app)
        XCTAssertTrue(hasSelection("Kilometers", on: app.buttons["settings.totalDistance"]))
        XCTAssertTrue(hasSelection("Meters", on: app.buttons["settings.paceGap"]))
    }

    @MainActor
    func testSettingsAndLocationShortcutAtLargestTextSize() throws {
        continueAfterFailure = false
        let app = makeApp()
        app.launchArguments += ["-UIPreferredContentSizeCategoryName", "UICTContentSizeCategoryAccessibilityXXXL"]
        launchWithFreshLocationDecision(app)

        respondToLocationPrompt("Don’t Allow")
        XCTAssertFalse(app.buttons["Start Run"].isEnabled)
        let gear = app.buttons["appSettings"]
        XCTAssertTrue(gear.waitForExistence(timeout: 30))
        XCTAssertEqual(gear.label, "Settings")
        XCTAssertGreaterThanOrEqual(gear.frame.width, 44)
        XCTAssertGreaterThanOrEqual(gear.frame.height, 44)
        openSettings(app)
        try app.performAccessibilityAudit(for: [.hitRegion, .sufficientElementDescription])
        choose("Kilometers", in: "settings.totalDistance", app: app)
        capture("Settings Accessibility Text", in: app)
        closeSettings(app)

        let systemSettings = app.buttons["Open iPhone Settings"]
        reveal(systemSettings, in: app)
        XCTAssertTrue(systemSettings.isHittable)
        XCTAssertTrue(gear.isHittable)
        capture("Location Shortcut Accessibility Text", in: app)
        openSettings(app)
        XCTAssertTrue(app.navigationBars["Settings"].exists)
        verifyLargeTextRun(in: app)
    }

    @MainActor
    private func verifyLargeTextRun(in app: XCUIApplication) {
        launchWithFreshLocationDecision(app)
        respondToLocationPrompt("Allow While Using App")
        let setupTarget = app.staticTexts["targetRate"].label
        startRun(app)
        let end = app.buttons["End Run"]
        XCTAssertTrue(end.isHittable)
        XCTAssertEqual(app.staticTexts["liveTarget"].label, "Target \(setupTarget)")
        waitForNonzeroDistance(in: app, unit: "km")
        capture("Active Run Accessibility Text", in: app)
        openSettings(app)
        closeSettings(app)
        XCTAssertTrue(end.isHittable)
        end.tap()

        XCTAssertTrue(app.staticTexts["Run complete"].waitForExistence(timeout: 10))
        capture("Summary Accessibility Text", in: app)
        openSettings(app)
        closeSettings(app)
        let done = app.buttons["Done"]
        reveal(done, in: app)
        done.tap()
        XCTAssertTrue(app.staticTexts["targetRate"].waitForExistence(timeout: 10))
    }

    @MainActor
    private func makeApp() -> XCUIApplication {
        let app = XCUIApplication()
        app.launchArguments += ["-AppleLanguages", "(en)", "-AppleLocale", "en_US"]
        return app
    }

    @MainActor
    private func launchWithFreshLocationDecision(_ app: XCUIApplication) {
        if app.state != .notRunning {
            app.terminate()
        }
        app.resetAuthorizationStatus(for: .location)
        app.launch()
    }

    @MainActor
    private func startRun(_ app: XCUIApplication) {
        let start = app.buttons["Start Run"]
        XCTAssertTrue(start.waitForExistence(timeout: 60))
        // A single Simulator accessibility query can take up to 30 seconds.
        // Let XCTest finish that query instead of interrupting it with a shorter outer wait.
        XCTAssertTrue(start.wait(for: \.isEnabled, toEqual: true, timeout: 45), "Start Run should become enabled.")
        reveal(start, in: app)
        start.tap()
        XCTAssertTrue(app.buttons["End Run"].waitForExistence(timeout: 30), "Tapping Start Run should start a run.")
    }

    @MainActor
    private func respondToLocationPrompt(_ title: String) {
        let springboard = XCUIApplication(bundleIdentifier: "com.apple.springboard")
        let response = springboard.buttons[title]
        XCTAssertTrue(response.waitForExistence(timeout: 60), "Pacerr should request location on startup.")
        response.tap()
    }

    @MainActor
    private func openSettings(_ app: XCUIApplication) {
        let settings = app.buttons["appSettings"]
        XCTAssertTrue(settings.waitForExistence(timeout: 10))
        settings.tap()
        XCTAssertTrue(app.navigationBars["Settings"].waitForExistence(timeout: 10))
    }

    @MainActor
    private func closeSettings(_ app: XCUIApplication) {
        app.buttons["settings.close"].tap()
        XCTAssertTrue(app.navigationBars["Settings"].waitForNonExistence(timeout: 10))
    }

    @MainActor
    private func hasSelection(_ choice: String, on control: XCUIElement) -> Bool {
        (control.value as? String) == choice || control.label.hasSuffix(", \(choice)")
    }

    @MainActor
    private func choose(_ choice: String, in identifier: String, app: XCUIApplication) {
        let control = app.buttons[identifier]
        reveal(control, in: app)
        if hasSelection(choice, on: control) {
            return
        }
        let item = app.buttons[choice]
        control.tap()
        if !item.waitForExistence(timeout: 5), control.isHittable, !item.exists {
            // The simulator can drop the tap while the sheet is settling.
            control.tap()
        }
        XCTAssertTrue(item.waitForExistence(timeout: 10), "The picker \(identifier) should offer \(choice).")
        item.tap()
        XCTAssertTrue(item.waitForNonExistence(timeout: 10))
        XCTAssertTrue(hasSelection(choice, on: control), "\(control.label) should show \(choice).")
    }

    @MainActor
    private func reveal(_ element: XCUIElement, in app: XCUIApplication) {
        // Scroll beside the target wheels so a swipe cannot edit the draft.
        let bottom = app.coordinate(withNormalizedOffset: CGVector(dx: 0.96, dy: 0.8))
        let top = app.coordinate(withNormalizedOffset: CGVector(dx: 0.96, dy: 0.3))
        for _ in 0 ..< 5 {
            if element.isHittable {
                return
            }
            bottom.press(forDuration: 0.02, thenDragTo: top)
        }
        XCTAssertTrue(element.isHittable)
    }

    @MainActor
    private func waitForLabel(_ label: String, on element: XCUIElement, timeout: TimeInterval) {
        let expectation = XCTNSPredicateExpectation(
            predicate: NSPredicate(format: "label == %@", label),
            object: element
        )
        XCTAssertEqual(XCTWaiter.wait(for: [expectation], timeout: timeout), .completed)
    }

    @MainActor
    private func waitForNonzeroDistance(in app: XCUIApplication, unit: String) {
        let matching = app.staticTexts.matching(
            NSPredicate(
                format: "identifier == 'liveDistance' AND label ENDSWITH %@ AND label != %@",
                " \(unit)",
                "0.00 \(unit)"
            )
        )
        XCTAssertTrue(matching.firstMatch.waitForExistence(timeout: 25))
    }

    private func elapsedSeconds(_ text: String?) -> Int {
        (text ?? "").split(separator: ":").compactMap { Int($0) }.reduce(0) { $0 * 60 + $1 }
    }

    @MainActor
    private func capture(_ name: String, in app: XCUIApplication) {
        let attachment = XCTAttachment(screenshot: app.screenshot())
        attachment.name = name
        attachment.lifetime = .keepAlways
        add(attachment)
    }

    @MainActor
    func testRelaunchAfterDenialShowsDismissibleSettingsReminder() {
        continueAfterFailure = false
        let app = makeApp()
        launchWithFreshLocationDecision(app)
        respondToLocationPrompt("Allow While Using App")
        launchWithFreshLocationDecision(app)
        respondToLocationPrompt("Don’t Allow")
        XCTAssertTrue(app.buttons["Start Run"].waitForExistence(timeout: 10))
        XCTAssertFalse(app.buttons["Start Run"].isEnabled)
        XCTAssertFalse(app.alerts["Location Access Is Off"].exists)

        app.terminate()
        app.launch()
        let reminder = app.alerts["Location Access Is Off"]
        XCTAssertTrue(reminder.waitForExistence(timeout: 15))
        XCTAssertTrue(reminder.buttons["Open iPhone Settings"].exists)
        reminder.buttons["Not Now"].tap()
        XCTAssertTrue(reminder.waitForNonExistence(timeout: 5))
        XCTAssertFalse(app.buttons["Start Run"].isEnabled)
        openSettings(app)
    }

    @MainActor
    func testForegroundPreparationTimesOutAndCanBeRefreshed() {
        continueAfterFailure = false
        let app = makeApp()
        launchWithFreshLocationDecision(app)
        respondToLocationPrompt("Allow While Using App")
        let readiness = app.staticTexts["gpsReadiness"]
        waitForLabel("GPS ready", on: readiness, timeout: 30)
        waitForLabel("GPS idle", on: readiness, timeout: 130)

        XCUIDevice.shared.press(.home)
        app.activate()
        waitForLabel("GPS ready", on: readiness, timeout: 30)
        waitForLabel("GPS idle", on: readiness, timeout: 130)

        let refresh = app.buttons["Refresh GPS"]
        XCTAssertTrue(refresh.isHittable)
        refresh.tap()
        waitForLabel("GPS ready", on: readiness, timeout: 30)
    }
}

@MainActor
extension RunSmokeTests {
    private func verifyNextRunStartsFromZero(in app: XCUIApplication) {
        startRun(app)
        XCTAssertEqual(app.staticTexts["liveDistance"].label, "0.00 km")
        app.buttons["End Run"].tap()
        XCTAssertTrue(app.staticTexts["Run complete"].waitForExistence(timeout: 10))
        app.buttons["Done"].tap()
    }

    private func verifySummaryConversions(in app: XCUIApplication) {
        XCTAssertTrue(app.staticTexts["Run complete"].waitForExistence(timeout: 10))
        let distance = app.staticTexts["summaryDistance"]
        let duration = app.staticTexts["summaryElapsed"].label
        let average = app.staticTexts["summaryAverage"]
        let metricDistance = distance.label
        let speedAverage = average.label
        XCTAssertTrue(metricDistance.hasSuffix(" km"))
        XCTAssertTrue(speedAverage.hasSuffix(" km/h"))
        XCTAssertEqual(app.staticTexts["summaryTarget"].label, "≈9.651 km/h")
        capture("Summary", in: app)

        openSettings(app)
        choose("Miles", in: "settings.totalDistance", app: app)
        choose("Pace", in: "settings.rateDirection", app: app)
        choose("Minutes", in: "settings.rateTime", app: app)
        closeSettings(app)
        XCTAssertTrue(distance.label.hasSuffix(" mi"))
        XCTAssertEqual(app.staticTexts["summaryElapsed"].label, duration)
        XCTAssertTrue(average.label.hasSuffix("/km"))
        XCTAssertEqual(app.staticTexts["summaryTarget"].label, "6:13/km")

        openSettings(app)
        choose("Kilometers", in: "settings.totalDistance", app: app)
        choose("Speed", in: "settings.rateDirection", app: app)
        closeSettings(app)
        XCTAssertEqual(distance.label, metricDistance)
        XCTAssertEqual(app.staticTexts["summaryElapsed"].label, duration)
        XCTAssertEqual(average.label, speedAverage)
        XCTAssertEqual(app.staticTexts["summaryTarget"].label, "≈9.651 km/h")
    }
}
