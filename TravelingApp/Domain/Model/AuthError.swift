import Foundation

enum AuthError: Error, Equatable {
    /// La API ha rechazado los datos; el mensaje esta escrito para el usuario.
    case rejected(String)
    /// No hay conexion o la respuesta no es la esperada.
    case unavailable
}
