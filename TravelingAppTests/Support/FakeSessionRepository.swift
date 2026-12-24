import Foundation
@testable import TravelingApp

final class FakeSessionRepository: SessionRepository {
    private(set) var stored: Session?

    init(stored: Session? = nil) {
        self.stored = stored
    }

    func load() -> Session? { stored }
    func save(_ session: Session) throws { stored = session }
    func clear() { stored = nil }
}
