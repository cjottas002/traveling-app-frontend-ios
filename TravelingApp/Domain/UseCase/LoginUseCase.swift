import Foundation

struct LoginUseCase {
    let authRepository: AuthRepository
    let sessionRepository: SessionRepository

    func callAsFunction(username: String, password: String) async throws {
        let session = try await authRepository.login(username: username, password: password)
        try sessionRepository.save(session)
    }
}
