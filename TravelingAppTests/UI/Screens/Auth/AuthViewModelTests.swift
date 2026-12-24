import Testing
@testable import TravelingApp

@MainActor
struct AuthViewModelTests {

    @Test(arguments: [
        ("admin", "secret", true),
        ("", "secret", false),
        ("   ", "secret", false),
        ("admin", "", false),
    ])
    func loginNeedsUsernameAndPassword(username: String, password: String, isEnabled: Bool) {
        let viewModel = makeViewModel(username: username, password: password)

        #expect(viewModel.isLoginEnabled == isEnabled)
    }

    @Test func loginIsRejectedWithoutCredentials() async {
        let viewModel = makeViewModel(username: "", password: "")

        let isLoggedIn = await viewModel.login()

        #expect(!isLoggedIn)
        #expect(!viewModel.isLoading)
    }

    @Test func loginClearsThePreviousError() async {
        let viewModel = makeViewModel(username: "admin", password: "secret")
        viewModel.errorMessage = "Error"

        let isLoggedIn = await viewModel.login()

        #expect(isLoggedIn)
        #expect(viewModel.errorMessage == nil)
        #expect(!viewModel.isLoading)
    }

    private func makeViewModel(username: String, password: String) -> AuthViewModel {
        let viewModel = AuthViewModel()
        viewModel.username = username
        viewModel.password = password
        return viewModel
    }
}
