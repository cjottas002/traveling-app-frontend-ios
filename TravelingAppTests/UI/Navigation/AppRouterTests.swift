import Testing
@testable import TravelingApp

@MainActor
struct AppRouterTests {

    @Test func startsOnTheSplashAndGoesToTheRequestedDestination() {
        let router = AppRouter()
        #expect(router.destination == .splash)

        router.go(to: .login)

        #expect(router.destination == .login)
    }
}
