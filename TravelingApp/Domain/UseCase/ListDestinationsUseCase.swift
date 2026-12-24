import Foundation

/// Si la sesion ha caducado, tambien la olvida: hay que volver a entrar.
struct ListDestinationsUseCase {
    let destinationRepository: DestinationRepository
    let sessionRepository: SessionRepository

    func callAsFunction() async throws -> [Destination] {
        do {
            return try await destinationRepository.list()
        } catch DestinationError.sessionExpired {
            sessionRepository.clear()
            throw DestinationError.sessionExpired
        }
    }
}
