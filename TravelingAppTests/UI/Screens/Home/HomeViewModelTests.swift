import Testing
@testable import TravelingApp

@MainActor
struct HomeViewModelTests {

    @Test func showsTheUserAndForgetsTheSessionOnLogout() {
        let sessions = FakeSessionRepository(stored: SessionMother.session())
        let viewModel = HomeViewModel(
            restoreSession: RestoreSessionUseCase(sessionRepository: sessions),
            logout: LogoutUseCase(sessionRepository: sessions)
        )
        #expect(viewModel.username == "admin")

        viewModel.logout()

        #expect(sessions.stored == nil)
    }
}
