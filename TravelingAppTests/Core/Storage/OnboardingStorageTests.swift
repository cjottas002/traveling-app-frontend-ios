import Foundation
import Testing
@testable import TravelingApp

@MainActor
struct OnboardingStorageTests {

    @Test func remembersThatTheOnboardingWasSeen() throws {
        let suiteName = "OnboardingStorageTests"
        let defaults = try #require(UserDefaults(suiteName: suiteName))
        defaults.removePersistentDomain(forName: suiteName)
        defer { defaults.removePersistentDomain(forName: suiteName) }
        let storage = OnboardingStorage(defaults: defaults)
        #expect(!storage.hasSeenOnboarding)

        storage.hasSeenOnboarding = true

        #expect(OnboardingStorage(defaults: defaults).hasSeenOnboarding)
    }
}
