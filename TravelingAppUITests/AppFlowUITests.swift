import XCTest

final class AppFlowUITests: XCTestCase {

    private var backend: StubBackend!

    override func setUpWithError() throws {
        continueAfterFailure = false
        backend = try StubBackend()
    }

    override func tearDown() {
        backend.stop()
    }

    @MainActor
    func testFirstLaunchGoesThroughTheOnboardingToTheLogin() {
        let app = launchApp(hasSeenOnboarding: false)

        tap(app.buttons["Get started"])
        tap(app.buttons["Continue"])
        tap(app.buttons["Log in"])

        XCTAssertTrue(app.textFields["Username"].waitForExistence(timeout: 5))
    }

    @MainActor
    func testLoginKeepsTheSessionUntilLogout() {
        let app = launchApp(hasSeenOnboarding: true)
        XCTAssertTrue(app.textFields["Username"].waitForExistence(timeout: 10))
        XCTAssertFalse(app.buttons["Log in"].isEnabled)

        fillLogin(in: app, username: "admin", password: "secret")
        XCTAssertTrue(app.keyboards.firstMatch.exists)
        XCTAssertTrue(app.buttons["Log in"].isHittable, "The keyboard covers the button")
        tap(app.buttons["Log in"])
        XCTAssertTrue(app.staticTexts["admin"].waitForExistence(timeout: 5))

        app.terminate()
        app.launch()
        XCTAssertTrue(app.staticTexts["admin"].waitForExistence(timeout: 10))

        tap(app.buttons["Log out"])
        XCTAssertTrue(app.textFields["Username"].waitForExistence(timeout: 5))
    }

    @MainActor
    func testRejectedLoginExplainsTheReason() {
        let app = launchApp(hasSeenOnboarding: true)

        fillLogin(in: app, username: "admin", password: "wrong")
        tap(app.buttons["Log in"])

        XCTAssertTrue(app.staticTexts["Wrong username or password"].waitForExistence(timeout: 5))
        XCTAssertTrue(app.textFields["Username"].exists)
    }

    @MainActor
    func testPasswordCanBeShownAndHidden() {
        let app = launchApp(hasSeenOnboarding: true)

        tap(app.buttons["Show password"])
        XCTAssertTrue(app.textFields["Password"].waitForExistence(timeout: 5))

        tap(app.buttons["Hide password"])
        XCTAssertTrue(app.secureTextFields["Password"].waitForExistence(timeout: 5))
    }

    /// Starts once the splash has gone, in English and with a known onboarding state.
    @MainActor
    private func launchApp(hasSeenOnboarding: Bool) -> XCUIApplication {
        let app = XCUIApplication()
        app.launchArguments = ["-AppleLanguages", "(en)", "-hasSeenOnboarding", hasSeenOnboarding ? "YES" : "NO", "-BackendBaseURL", backend.url]
        app.launch()
        let splash = app.staticTexts["Traveling"]
        if hasSeenOnboarding, app.buttons["Log out"].waitForExistence(timeout: 4) {
            // Another test failed before logging out.
            app.buttons["Log out"].tap()
        }
        XCTAssertTrue(splash.waitForNonExistence(timeout: 10))
        return app
    }

    @MainActor
    private func fillLogin(in app: XCUIApplication, username: String, password: String) {
        tap(app.textFields["Username"])
        app.textFields["Username"].typeText(username)
        tap(app.secureTextFields["Password"])
        app.secureTextFields["Password"].typeText(password)
    }

    @MainActor
    private func tap(_ element: XCUIElement) {
        XCTAssertTrue(element.waitForExistence(timeout: 10), "\(element) did not appear")
        element.tap()
    }
}
