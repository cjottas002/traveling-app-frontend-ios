import Foundation

enum DestinationError: Error, Equatable {
    /// La API ya no acepta el token.
    case sessionExpired
    /// No hay conexion o la respuesta no es la esperada.
    case unavailable
}
