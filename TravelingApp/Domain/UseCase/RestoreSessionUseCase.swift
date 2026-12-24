import Foundation

/// Devuelve la sesion guardada. La borra si el token ha caducado, porque la
/// API ya no lo aceptaria.
struct RestoreSessionUseCase {
    let sessionRepository: SessionRepository

    func callAsFunction(now: Date = .now) -> Session? {
        guard let session = sessionRepository.load() else { return nil }
        guard session.isValid(at: now) else {
            sessionRepository.clear()
            return nil
        }
        return session
    }
}
