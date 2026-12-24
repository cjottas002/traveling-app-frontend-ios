import Foundation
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
        let viewModel = makeViewModel()
        viewModel.errorMessage = "Error"

        let isLoggedIn = await viewModel.login()

        #expect(isLoggedIn)
        #expect(viewModel.errorMessage == nil)
        #expect(!viewModel.isLoading)
    }

    @Test func showsTheReasonSentByTheApi() async {
        let viewModel = makeViewModel(result: .failure(AuthError.rejected("Usuario o contraseña incorrectos")))

        let isLoggedIn = await viewModel.login()

        #expect(!isLoggedIn)
        #expect(viewModel.errorMessage == "Usuario o contraseña incorrectos")
        #expect(!viewModel.isLoading)
    }

    @Test func showsAGenericMessageWithoutConnection() async {
        let viewModel = makeViewModel(result: .failure(AuthError.unavailable))

        let isLoggedIn = await viewModel.login()

        #expect(!isLoggedIn)
        #expect(viewModel.errorMessage == String(localized: "login_failed"))
    }

    private func makeViewModel(
        username: String = "admin",
        password: String = "secret",
        result: Result<Session, Error> = .success(SessionMother.session())
    ) -> AuthViewModel {
        let login = LoginUseCase(authRepository: FakeAuthRepository(result: result), sessionRepository: FakeSessionRepository())
        let viewModel = AuthViewModel(login: login)
        viewModel.username = username
        viewModel.password = password
        return viewModel
    }
}
