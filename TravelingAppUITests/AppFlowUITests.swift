import XCTest

final class AppFlowUITests: XCTestCase {

    override func setUp() {
        continueAfterFailure = false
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
    func testReturningUserLogsInWithoutTheOnboarding() {
        let app = launchApp(hasSeenOnboarding: true)
        let username = app.textFields["Username"]
        XCTAssertTrue(username.waitForExistence(timeout: 10))
        XCTAssertFalse(app.buttons["Log in"].isEnabled)

        tap(username)
        username.typeText("admin")
        let password = app.secureTextFields["Password"]
        tap(password)
        password.typeText("secret")
        XCTAssertTrue(app.keyboards.firstMatch.exists)
        XCTAssertTrue(app.buttons["Log in"].isHittable, "The keyboard covers the button")
        tap(app.buttons["Log in"])

        XCTAssertTrue(app.staticTexts["Traveling"].waitForExistence(timeout: 5))
        XCTAssertFalse(username.exists)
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
        app.launchArguments = ["-AppleLanguages", "(en)", "-hasSeenOnboarding", hasSeenOnboarding ? "YES" : "NO"]
        app.launch()
        let splash = app.staticTexts["Traveling"]
        XCTAssertTrue(splash.waitForNonExistence(timeout: 10))
        return app
    }

    @MainActor
    private func tap(_ element: XCUIElement) {
        XCTAssertTrue(element.waitForExistence(timeout: 10), "\(element) did not appear")
        element.tap()
    }
}
