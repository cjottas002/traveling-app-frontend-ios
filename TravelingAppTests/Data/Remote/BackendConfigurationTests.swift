import Foundation
import Testing
@testable import TravelingApp

@MainActor
struct BackendConfigurationTests {

    @Test func theLaunchArgumentReplacesTheUrlOfTheBuild() throws {
        let suiteName = "BackendConfigurationTests"
        let defaults = try #require(UserDefaults(suiteName: suiteName))
        defer { defaults.removePersistentDomain(forName: suiteName) }
        defaults.removePersistentDomain(forName: suiteName)
        let info = [BackendConfiguration.key: "http://localhost:5090"]
        #expect(BackendConfiguration.baseURL(defaults: defaults, info: info).port == 5090)

        defaults.set("http://localhost:1234", forKey: BackendConfiguration.key)

        #expect(BackendConfiguration.baseURL(defaults: defaults, info: info).port == 1234)
    }
}
