import Foundation

/// Cuerpo de las peticiones de inicio de sesion y de registro.
struct CredentialsDTO: Encodable {
    let username: String
    let password: String
}
