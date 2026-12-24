import Foundation
import Testing
@testable import TravelingApp

@MainActor
struct ListDestinationsUseCaseTests {

    private let sessions = FakeSessionRepository(stored: SessionMother.session())

    @Test func returnsTheDestinations() async throws {
        let destinations = [DestinationMother.destination()]
        let list = ListDestinationsUseCase(destinationRepository: FakeDestinationRepository(.success(destinations)), sessionRepository: sessions)

        #expect(try await list() == destinations)
        #expect(sessions.stored != nil)
    }

    @Test(arguments: [(DestinationError.sessionExpired, false), (.unavailable, true)])
    func forgetsOnlyTheExpiredSession(error: DestinationError, keepsSession: Bool) async {
        let list = ListDestinationsUseCase(destinationRepository: FakeDestinationRepository(.failure(error)), sessionRepository: sessions)

        await #expect(throws: error) { try await list() }

        #expect((sessions.stored != nil) == keepsSession)
    }
}
