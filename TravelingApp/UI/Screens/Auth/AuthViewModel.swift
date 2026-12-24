import Foundation
import Observation

/// ViewModel compartido por las pantallas del feature `Auth`
/// (login, register, forgot password). De momento solo expone el estado de
/// login; conforme se añadan Register y ForgotPassword, sus campos viven
/// aqui mismo (mismo patron que `AuthViewModel` de TurnoX).
@Observable
final class AuthViewModel {
    var username: String = ""
    var password: String = ""
    var errorMessage: String?
    var isLoading: Bool = false

    var isLoginEnabled: Bool {
        !username.trimmingCharacters(in: .whitespaces).isEmpty &&
        !password.isEmpty
    }

    private let loginUseCase: LoginUseCase

    init(login: LoginUseCase) {
        loginUseCase = login
    }

    /// Devuelve si se ha iniciado sesion; si no, `errorMessage` explica el motivo.
    func login() async -> Bool {
        guard isLoginEnabled, !isLoading else { return false }

        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        do {
            try await loginUseCase(username: username.trimmingCharacters(in: .whitespaces), password: password)
            return true
        } catch AuthError.rejected(let message) {
            errorMessage = message
        } catch {
            errorMessage = String(localized: "login_failed")
        }
        return false
    }
}
