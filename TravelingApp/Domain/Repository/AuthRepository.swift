import Foundation

protocol AuthRepository {
    /// Lanza `AuthError` si no se puede iniciar sesion.
    func login(username: String, password: String) async throws -> Session
}
