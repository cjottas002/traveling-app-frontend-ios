import Foundation
import Testing
@testable import TravelingApp

@MainActor
struct LoginUseCaseTests {

    private let sessions = FakeSessionRepository()

    @Test func storesTheSession() async throws {
        let session = SessionMother.session()
        let login = LoginUseCase(authRepository: FakeAuthRepository(result: .success(session)), sessionRepository: sessions)

        try await login(username: "admin", password: "secret")

        #expect(sessions.stored == session)
    }

    @Test func storesNothingWhenTheCredentialsAreRejected() async {
        let failure = AuthError.rejected("Wrong")
        let login = LoginUseCase(authRepository: FakeAuthRepository(result: .failure(failure)), sessionRepository: sessions)

        await #expect(throws: failure) { try await login(username: "admin", password: "x") }

        #expect(sessions.stored == nil)
    }
}
