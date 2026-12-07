import SwiftUI

// Practice app for XCUITest — a tiny login flow.
// Valid login is:  testuser / password123
// Everything the tests need has an accessibility identifier.
// Do NOT change the identifiers — your tests depend on them.
struct ContentView: View {
    @State private var username = ""
    @State private var password = ""
    @State private var errorMessage = ""
    @State private var isLoggedIn = false

    var body: some View {
        if isLoggedIn {
            VStack(spacing: 16) {
                Text("Welcome back")
                    .font(.title)
                    .accessibilityIdentifier("homeTitle")
                Text("You are signed in as \(username)")
                    .accessibilityIdentifier("welcomeText")
                Button("Log out") {
                    isLoggedIn = false
                    username = ""
                    password = ""
                    errorMessage = ""
                }
                .accessibilityIdentifier("logoutButton")
            }
            .padding()
        } else {
            VStack(spacing: 16) {
                Text("Schwab Login Practice")
                    .font(.title)
                    .accessibilityIdentifier("loginTitle")

                TextField("Username", text: $username)
                    .textFieldStyle(.roundedBorder)
                    .autocapitalization(.none)
                    .accessibilityIdentifier("usernameField")

                SecureField("Password", text: $password)
                    .textFieldStyle(.roundedBorder)
                    .accessibilityIdentifier("passwordField")

                Button("Log in") {
                    if username == "testuser" && password == "password123" {
                        errorMessage = ""
                        isLoggedIn = true
                    } else {
                        errorMessage = "Invalid username or password. Please try again."
                    }
                }
                .accessibilityIdentifier("loginButton")

                if !errorMessage.isEmpty {
                    Text(errorMessage)
                        .foregroundColor(.red)
                        .accessibilityIdentifier("errorMessage")
                }

                Button("Need help?") {
                    errorMessage = "Help is on the way — this button is for the alert exercise."
                }
                .accessibilityIdentifier("helpButton")
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
}
