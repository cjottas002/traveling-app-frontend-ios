import Foundation
import Observation

/// Persists whether the user has already completed the onboarding flow.
/// Equivalent to `StoreBoarding` on Android (which uses DataStore).
@Observable
final class OnboardingStorage {
    private let key = "hasSeenOnboarding"
    private let defaults: UserDefaults

    var hasSeenOnboarding: Bool {
        didSet { defaults.set(hasSeenOnboarding, forKey: key) }
    }

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        self.hasSeenOnboarding = defaults.bool(forKey: key)
    }
}
