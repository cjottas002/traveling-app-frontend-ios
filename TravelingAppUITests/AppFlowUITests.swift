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

        fillLogin(in: app, username: "admin", password: "Secret123")
        XCTAssertTrue(app.keyboards.firstMatch.exists)
        XCTAssertTrue(app.buttons["Log in"].isHittable, "The keyboard covers the button")
        tap(app.buttons["Log in"])
        XCTAssertTrue(app.staticTexts["admin"].waitForExistence(timeout: 5))

        XCTAssertTrue(app.staticTexts["Oslo, Somewhere · city"].waitForExistence(timeout: 5))

        app.terminate()
        app.launch()
        XCTAssertTrue(app.staticTexts["admin"].waitForExistence(timeout: 10))

        tap(app.buttons["Log out"])
        XCTAssertTrue(app.textFields["Username"].waitForExistence(timeout: 5))
    }

    @MainActor
    func testExpiredSessionGoesBackToTheLogin() {
        let app = launchApp(hasSeenOnboarding: true)

        fillLogin(in: app, username: "expired", password: "Secret123")
        tap(app.buttons["Log in"])
        XCTAssertTrue(app.alerts["Your session has expired"].waitForExistence(timeout: 5))
        // iOS may ask to save the password on top of the alert.
        let notNow = app.buttons["Not Now"]
        if notNow.waitForExistence(timeout: 3) { notNow.tap() }
        tap(app.alerts.buttons["Log in"])

        XCTAssertTrue(app.textFields["Username"].waitForExistence(timeout: 5))
    }

    @MainActor
    func testDestinationsCanBeRetriedWithoutConnection() {
        let app = launchApp(hasSeenOnboarding: true)
        fillLogin(in: app, username: "admin", password: "Secret123")
        tap(app.buttons["Log in"])
        XCTAssertTrue(app.staticTexts["Oslo, Somewhere · city"].waitForExistence(timeout: 5))

        backend.stop()
        app.terminate()
        app.launch()
        tap(app.buttons["Try again"])
        XCTAssertTrue(app.staticTexts["Could not load the destinations"].waitForExistence(timeout: 5))

        tap(app.buttons["Log out"])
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
    func testRegisteredUserCanLogInWithoutTypingAgain() {
        let app = launchApp(hasSeenOnboarding: true)

        fillRegistration(in: app, username: "newuser")
        tap(app.buttons["Create account"].firstMatch)
        XCTAssertTrue(app.staticTexts["Account created. You can log in now."].waitForExistence(timeout: 5))
        tap(app.buttons["Log in"])

        XCTAssertTrue(app.staticTexts["newuser"].waitForExistence(timeout: 5))
        tap(app.buttons["Log out"])
    }

    @MainActor
    func testRejectedRegistrationExplainsTheReasonAndCanGoBack() {
        let app = launchApp(hasSeenOnboarding: true)

        fillRegistration(in: app, username: "taken")
        tap(app.buttons["Create account"].firstMatch)
        XCTAssertTrue(app.staticTexts["The user already exists"].waitForExistence(timeout: 5))

        app.navigationBars.buttons.firstMatch.tap()
        XCTAssertTrue(app.buttons["Log in"].waitForExistence(timeout: 5))
        XCTAssertFalse(app.staticTexts["The user already exists"].exists)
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
    private func fillRegistration(in app: XCUIApplication, username: String) {
        tap(app.buttons["Don't have an account? Sign up"])
        XCTAssertTrue(app.secureTextFields["Confirm password"].waitForExistence(timeout: 5))
        tap(app.textFields["Username"])
        app.textFields["Username"].typeText(username)
        tap(app.secureTextFields["Password"])
        dismissStrongPassword(in: app)
        app.secureTextFields["Password"].typeText("Secret123")
        tap(app.secureTextFields["Confirm password"])
        app.secureTextFields["Confirm password"].typeText("Secret123\n")
        app.switches.firstMatch.switches.firstMatch.tap()
    }

    /// iOS offers a strong password after the first character, and empties the field when it is declined.
    @MainActor
    private func dismissStrongPassword(in app: XCUIApplication) {
        let password = app.secureTextFields["Password"]
        password.typeText("S")
        let close = app.buttons["Close"]
        if close.waitForExistence(timeout: 5) {
            close.tap()
            XCTAssertTrue(close.waitForNonExistence(timeout: 5))
        } else {
            password.typeText(XCUIKeyboardKey.delete.rawValue)
        }
    }

    @MainActor
    private func tap(_ element: XCUIElement) {
        XCTAssertTrue(element.waitForExistence(timeout: 10), "\(element) did not appear")
        element.tap()
    }
}
