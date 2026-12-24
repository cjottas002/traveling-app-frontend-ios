import Foundation

struct AuthRepositoryImpl: AuthRepository {
    let client: APIClient

    func login(username: String, password: String) async throws -> Session {
        let response = try await sendLogin(LoginRequestDTO(username: username, password: password))

        if let session = response.data?.toSession(username: username) { return session }

        let messages = (response.errors ?? []).compactMap(\.errorMessage)
        throw messages.isEmpty ? AuthError.unavailable : AuthError.rejected(messages.joined(separator: "\n"))
    }

    private func sendLogin(_ request: LoginRequestDTO) async throws -> APIResponseDTO<LoginDTO> {
        do {
            return try await client.post("api/Account/Login", body: request)
        } catch {
            throw AuthError.unavailable
        }
    }
}
