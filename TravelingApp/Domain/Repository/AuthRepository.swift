import Foundation

protocol AuthRepository {
    /// Lanza `AuthError` si no se puede iniciar sesion.
    func login(username: String, password: String) async throws -> Session

    /// Lanza `AuthError` si no se puede crear la cuenta.
    func register(username: String, password: String) async throws
}
