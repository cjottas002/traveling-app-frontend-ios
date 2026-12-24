import Foundation
import Testing
@testable import TravelingApp

@MainActor
struct RestoreSessionUseCaseTests {

    private let now = Date(timeIntervalSince1970: 1_000)

    @Test func returnsTheSessionWhileItIsValid() {
        let session = SessionMother.session(expiresAt: now.addingTimeInterval(1))

        #expect(RestoreSessionUseCase(sessionRepository: FakeSessionRepository(stored: session))(now: now) == session)
    }

    @Test func forgetsTheExpiredSession() {
        let sessions = FakeSessionRepository(stored: SessionMother.session(expiresAt: now))

        #expect(RestoreSessionUseCase(sessionRepository: sessions)(now: now) == nil)
        #expect(sessions.stored == nil)
    }
}
