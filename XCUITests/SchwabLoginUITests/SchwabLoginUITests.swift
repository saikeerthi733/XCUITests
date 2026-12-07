import XCTest

// XCUITest practice — YOU write the tests below.
// testAppLaunches() already passes. The other four are stubs:
// they fail on purpose with XCTFail("TODO ...") until you implement them.
// Push to GitHub, watch Actions run them, fix from the logs.
//
// Accessibility identifiers in the app (do not guess others):
//   loginTitle, usernameField, passwordField, loginButton,
//   errorMessage, homeTitle, welcomeText, logoutButton, helpButton
// Valid login: testuser / password123

final class SchwabLoginUITests: XCTestCase {
    var app: XCUIApplication!

    override func setUpWithError() throws {
        continueAfterFailure = false
        app = XCUIApplication()
        app.launch()
    }

    override func tearDownWithError() throws {
        app = nil
    }

    func testAppLaunches() throws {
        XCTAssertTrue(app.staticTexts["loginTitle"].exists)
    }

    // EXERCISE 1 — Successful login
    // Steps: type testuser into usernameField, password123 into
    // passwordField, tap loginButton, assert homeTitle exists
    // and welcomeText contains "testuser".
    func testSuccessfulLogin() throws {
        XCTFail("TODO: Exercise 1 — write the successful login test")
    }

    // EXERCISE 2 — Failed login
    // Steps: type testuser / wrongpassword, tap loginButton,
    // assert errorMessage exists and homeTitle does NOT exist.
    func testFailedLoginShowsError() throws {
        XCTFail("TODO: Exercise 2 — write the failed login test")
    }

    // EXERCISE 3 — Empty login
    // Steps: tap loginButton with both fields empty,
    // assert errorMessage exists.
    // Hint: what does the app do when both fields are empty?
    func testEmptyLoginShowsError() throws {
        XCTFail("TODO: Exercise 3 — write the empty login test")
    }

    // EXERCISE 4 — Login then log out
    // Steps: log in successfully, tap logoutButton,
    // assert loginTitle exists again.
    // Hint: reuse the Exercise 1 steps first, then log out.
    func testLoginThenLogout() throws {
        XCTFail("TODO: Exercise 4 — write the login-then-logout test")
    }
}
