import Foundation

protocol SessionRepository {
    func load() -> Session?
    func save(_ session: Session) throws
    func clear()
}
