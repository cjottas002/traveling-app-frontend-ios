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

    /// Performs the login request. This will be wired to a real auth use
    /// case (`Domain/UseCase/LoginUseCase.swift`) once the domain/data layers
    /// land; for now it emulates a successful call.
    func login() async -> Bool {
        guard isLoginEnabled else { return false }
        isLoading = true
        defer { isLoading = false }
        try? await Task.sleep(for: .milliseconds(400))
        errorMessage = nil
        return true
    }
}
