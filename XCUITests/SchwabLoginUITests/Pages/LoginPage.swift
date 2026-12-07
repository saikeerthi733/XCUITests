import XCTest


final class LoginPage{
  private let app: XCUIApplication

  init(app : XCUIApplication){
    self.app = app
  }
  private var usernamefield: XCUIElement{
    app.textFields["usernamefield"]
  }
  private var passwordfield : XCUIElement{
    app.secureTextFields["passwordfield"]
  }
  private var LoginButton : XCUIElement{
    app.buttons["LoginButton"]
  }
  private var errorMessage : XCUIElement{
    app.staticTexts("error meesage")
  
  }
  // Business logic
  func login(String username, String password) {
    XCAssertTrue(usernamenameField.waitforExistence(timeout:10))
    usernamefield.tap()
    usernamefield.typetext(username)
    XCAssertTrue(passwordfield.waitforExistence(timeout: 10))
    passwordfield.tap()
    passwordfield.tap()
    passwordfield.typetext(password)

    LoginButton.tap()
    func isErrorDisplayed() -> Bool{
      errorMessage.waitForExistence(timeout:5)
    }
                 
  }
  
  
  
  
