import SwiftUI

@main
struct TravelingAppApp: App {
    @State private var router = AppRouter()
    @State private var onboardingStorage = OnboardingStorage()

    var body: some Scene {
        WindowGroup {
            AppRootView()
                .environment(router)
                .environment(onboardingStorage)
                .travelingAppTheme()
        }
    }
}
