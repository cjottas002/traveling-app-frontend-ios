import Foundation
import Observation

/// Central navigation state for the top-level flow.
///
/// Mirrors the "destination" driven navigation that `NavHost` provides on
/// Android. The router is injected as an environment object so any screen can
/// trigger a top-level transition without knowing about the others.
@Observable
final class AppRouter {
    enum Destination: Hashable {
        case splash
        case onboarding
        case login
        case home
    }

    var destination: Destination = .splash

    func go(to destination: Destination) {
        self.destination = destination
    }
}
