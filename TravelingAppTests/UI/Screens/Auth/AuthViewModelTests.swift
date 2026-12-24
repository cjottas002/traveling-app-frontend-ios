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
        let viewModel = makeViewModel(repository: FakeAuthRepository(result: .failure(AuthError.rejected("Usuario o contraseña incorrectos"))))

        let isLoggedIn = await viewModel.login()

        #expect(!isLoggedIn)
        #expect(viewModel.errorMessage == "Usuario o contraseña incorrectos")
        #expect(!viewModel.isLoading)
    }

    @Test func showsAGenericMessageWithoutConnection() async {
        let viewModel = makeViewModel(repository: FakeAuthRepository(result: .failure(AuthError.unavailable)))

        let isLoggedIn = await viewModel.login()

        #expect(!isLoggedIn)
        #expect(viewModel.errorMessage == String(localized: "login_failed"))
    }

    @Test(arguments: [
        ("new", "Secret123", "Secret123", true, true),
        (" ", "Secret123", "Secret123", true, false),
        ("new", "secret", "secret", true, false),
        ("new", "Secret123", "Secret12", true, false),
        ("new", "Secret123", "Secret123", false, false),
    ])
    func registrationNeedsAValidForm(username: String, password: String, confirmation: String, terms: Bool, isEnabled: Bool) {
        let viewModel = makeViewModel(username: username, password: password)
        viewModel.confirmPassword = confirmation
        viewModel.hasAcceptedTerms = terms

        #expect(viewModel.isRegisterEnabled == isEnabled)
    }

    @Test func passwordWarningsWaitUntilSomethingIsTyped() {
        let viewModel = makeViewModel(password: "")
        #expect(!viewModel.showsPasswordRules)
        #expect(!viewModel.showsPasswordMismatch)

        viewModel.password = "secret"
        viewModel.confirmPassword = "other"

        #expect(viewModel.showsPasswordRules)
        #expect(viewModel.showsPasswordMismatch)
    }

    @Test func registeringLeavesTheLoginReady() async {
        let repository = FakeAuthRepository()
        let viewModel = makeRegistration(repository: repository, username: " new ")

        let isRegistered = await viewModel.register()

        #expect(isRegistered)
        #expect(viewModel.isRegistered)
        #expect(repository.registered == ["new"])
        #expect(viewModel.isLoginEnabled)
    }

    @Test(arguments: [
        (AuthError.rejected("El Usuario ya está registrado"), "El Usuario ya está registrado"),
        (AuthError.unavailable, String(localized: "register_failed")),
    ])
    func explainsWhyTheRegistrationFails(error: AuthError, message: String) async {
        let viewModel = makeRegistration(repository: FakeAuthRepository(result: .failure(error)))

        let isRegistered = await viewModel.register()

        #expect(!isRegistered)
        #expect(!viewModel.isRegistered)
        #expect(viewModel.errorMessage == message)
    }

    @Test func startRegistrationEmptiesTheForm() {
        let viewModel = makeRegistration(repository: FakeAuthRepository())
        viewModel.errorMessage = "Error"

        viewModel.startRegistration()

        #expect(viewModel.username.isEmpty && viewModel.password.isEmpty && viewModel.confirmPassword.isEmpty)
        #expect(!viewModel.hasAcceptedTerms)
        #expect(viewModel.errorMessage == nil)
    }

    private func makeRegistration(repository: FakeAuthRepository, username: String = "new") -> AuthViewModel {
        let viewModel = makeViewModel(username: username, password: "Secret123", repository: repository)
        viewModel.confirmPassword = "Secret123"
        viewModel.hasAcceptedTerms = true
        return viewModel
    }

    private func makeViewModel(
        username: String = "admin",
        password: String = "secret",
        repository: FakeAuthRepository? = nil
    ) -> AuthViewModel {
        let repository = repository ?? FakeAuthRepository()
        let viewModel = AuthViewModel(
            login: LoginUseCase(authRepository: repository, sessionRepository: FakeSessionRepository()),
            register: RegisterUseCase(authRepository: repository)
        )
        viewModel.username = username
        viewModel.password = password
        return viewModel
    }
}
