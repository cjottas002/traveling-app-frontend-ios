import Testing
@testable import TravelingApp

@MainActor
struct HomeViewModelTests {

    private let sessions = FakeSessionRepository(stored: SessionMother.session())
    private let destinations = [DestinationMother.destination()]

    @Test func showsTheUserAndForgetsTheSessionOnLogout() {
        let viewModel = makeViewModel(FakeDestinationRepository(.success([])))
        #expect(viewModel.username == "admin")

        viewModel.logout()

        #expect(sessions.stored == nil)
    }

    @Test func showsTheDestinations() async {
        let viewModel = makeViewModel(FakeDestinationRepository(.success(destinations)))

        await viewModel.load()

        #expect(viewModel.destinations == destinations)
        #expect(!viewModel.isLoading && !viewModel.hasFailed && !viewModel.isEmpty)
    }

    @Test func saysWhenThereAreNoDestinations() async {
        let viewModel = makeViewModel(FakeDestinationRepository(.success([])))

        await viewModel.load()

        #expect(viewModel.isEmpty)
    }

    @Test func keepsTheDestinationsWhenAReloadFailsAndRecovers() async {
        let viewModel = makeViewModel(
            FakeDestinationRepository(.success(destinations), .failure(DestinationError.unavailable), .success([]))
        )
        await viewModel.load()

        await viewModel.load()
        #expect(viewModel.hasFailed)
        #expect(viewModel.destinations == destinations)

        await viewModel.load()
        #expect(!viewModel.hasFailed)
        #expect(viewModel.isEmpty)
    }

    @Test func asksToLogInAgainWhenTheSessionExpires() async {
        let viewModel = makeViewModel(FakeDestinationRepository(.failure(DestinationError.sessionExpired)))

        await viewModel.load()

        #expect(viewModel.isSessionExpired)
        #expect(!viewModel.hasFailed && !viewModel.isEmpty)
        #expect(sessions.stored == nil)
    }

    @Test func aCancelledLoadIsNotAnError() async {
        let viewModel = makeViewModel(FakeDestinationRepository(.failure(CancellationError())))

        await viewModel.load()

        #expect(!viewModel.hasFailed && !viewModel.isSessionExpired && !viewModel.isLoading && !viewModel.isEmpty)
    }

    private func makeViewModel(_ repository: FakeDestinationRepository) -> HomeViewModel {
        HomeViewModel(
            restoreSession: RestoreSessionUseCase(sessionRepository: sessions),
            listDestinations: ListDestinationsUseCase(destinationRepository: repository, sessionRepository: sessions),
            logout: LogoutUseCase(sessionRepository: sessions)
        )
    }
}
