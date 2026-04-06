import Foundation
import Observation

@Observable
final class LoginViewModel {
    var username: String = ""
    var password: String = ""
    var errorMessage: String?
    var isLoading: Bool = false

    var isLoginEnabled: Bool {
        !username.trimmingCharacters(in: .whitespaces).isEmpty &&
        !password.isEmpty
    }

    /// Performs the login request. This will be wired to a real auth service
    /// once the data layer exists; for now it emulates a successful call.
    func login() async -> Bool {
        guard isLoginEnabled else { return false }
        isLoading = true
        defer { isLoading = false }
        try? await Task.sleep(for: .milliseconds(400))
        errorMessage = nil
        return true
    }
}
