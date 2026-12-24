import Foundation

protocol DestinationRepository {
    /// Todos los destinos, por nombre. Lanza `DestinationError`, o
    /// `CancellationError` si se cancela la tarea.
    func list() async throws -> [Destination]
}
