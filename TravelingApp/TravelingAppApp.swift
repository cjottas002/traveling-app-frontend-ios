import SwiftUI

@main
struct TravelingAppApp: App {
    @State private var router = AppRouter()
    @State private var onboardingStorage = OnboardingStorage()
    private let dependencies = AppDependencies()

    var body: some Scene {
        WindowGroup {
            AppRootView(dependencies: dependencies)
                .environment(router)
                .environment(onboardingStorage)
                .travelingAppTheme()
        }
    }
}
