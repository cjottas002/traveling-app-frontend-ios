import Foundation

struct RegisterUseCase {
    let authRepository: AuthRepository

    func callAsFunction(username: String, password: String) async throws {
        try await authRepository.register(username: username, password: password)
    }
}
