import Foundation

struct AuthRepositoryImpl: AuthRepository {
    let client: APIClient

    func login(username: String, password: String) async throws -> Session {
        let response: APIResponseDTO<LoginDTO> = try await send("Login", username: username, password: password)

        guard let session = response.data?.toSession(username: username) else { throw rejection(response.errors) }
        return session
    }

    func register(username: String, password: String) async throws {
        let response: APIResponseDTO<RegisterDTO> = try await send("Register", username: username, password: password)

        guard response.data?.isRegistered == true else { throw rejection(response.errors) }
    }

    private func send<Payload: Decodable>(_ action: String, username: String, password: String) async throws -> APIResponseDTO<Payload> {
        do {
            return try await client.post("api/Account/\(action)", body: CredentialsDTO(username: username, password: password))
        } catch {
            throw AuthError.unavailable
        }
    }

    private func rejection(_ errors: [APIErrorDTO]?) -> AuthError {
        let messages = (errors ?? []).compactMap(\.errorMessage)
        return messages.isEmpty ? .unavailable : .rejected(messages.joined(separator: "\n"))
    }
}
