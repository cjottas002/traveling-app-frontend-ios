import Foundation
import Observation

/// Estado de las pantallas de acceso. El login y el registro comparten el
/// usuario y la contraseña, asi que tras crear la cuenta ya estan rellenos.
@Observable
final class AuthViewModel {
    var username: String = ""
    var password: String = ""
    var confirmPassword: String = ""
    var hasAcceptedTerms: Bool = false
    var errorMessage: String?
    private(set) var isLoading: Bool = false
    private(set) var isRegistered: Bool = false

    var isLoginEnabled: Bool {
        !trimmedUsername.isEmpty && !password.isEmpty
    }

    var isRegisterEnabled: Bool {
        !trimmedUsername.isEmpty && PasswordPolicy.accepts(password) && password == confirmPassword && hasAcceptedTerms
    }

    var showsPasswordRules: Bool {
        !password.isEmpty && !PasswordPolicy.accepts(password)
    }

    var showsPasswordMismatch: Bool {
        !confirmPassword.isEmpty && password != confirmPassword
    }

    private var trimmedUsername: String {
        username.trimmingCharacters(in: .whitespaces)
    }

    private let loginUseCase: LoginUseCase
    private let registerUseCase: RegisterUseCase

    init(login: LoginUseCase, register: RegisterUseCase) {
        loginUseCase = login
        registerUseCase = register
    }

    /// Vacia el formulario al pasar del login al registro.
    func startRegistration() {
        username = ""
        password = ""
        confirmPassword = ""
        hasAcceptedTerms = false
        errorMessage = nil
        isRegistered = false
    }

    /// Devuelve si se ha iniciado sesion; si no, `errorMessage` explica el motivo.
    func login() async -> Bool {
        guard isLoginEnabled else { return false }
        return await perform(fallback: "login_failed") {
            try await loginUseCase(username: trimmedUsername, password: password)
        }
    }

    /// Devuelve si se ha creado la cuenta; si no, `errorMessage` explica el motivo.
    func register() async -> Bool {
        guard isRegisterEnabled else { return false }
        isRegistered = await perform(fallback: "register_failed") {
            try await registerUseCase(username: trimmedUsername, password: password)
        }
        return isRegistered
    }

    private func perform(fallback: LocalizedStringResource, _ action: () async throws -> Void) async -> Bool {
        guard !isLoading else { return false }

        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        do {
            try await action()
            return true
        } catch AuthError.rejected(let message) {
            errorMessage = message
        } catch {
            errorMessage = String(localized: fallback)
        }
        return false
    }
}
