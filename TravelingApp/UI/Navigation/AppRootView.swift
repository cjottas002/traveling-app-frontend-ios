import SwiftUI

/// Root container that swaps the visible feature based on the `AppRouter`
/// state. The first time the app runs it enters at `Splash` and decides
/// `Onboarding` / `Login` from there; on subsequent launches, once onboarding
/// is complete, it goes straight to `Login`.
struct AppRootView: View {
    @Environment(AppRouter.self) private var router
    @Environment(OnboardingStorage.self) private var onboardingStorage
    @Environment(\.appColors) private var colors

    var body: some View {
        ZStack {
            colors.background.ignoresSafeArea()

            switch router.destination {
            case .splash:
                SplashScreen {
                    if onboardingStorage.hasSeenOnboarding {
                        router.go(to: .login)
                    } else {
                        router.go(to: .onboarding)
                    }
                }
                .transition(.opacity)

            case .onboarding:
                OnboardingScreen()
                    .transition(.opacity)

            case .login:
                LoginScreen()
                    .transition(.opacity)

            case .home:
                HomeScreen()
                    .transition(.opacity)
            }
        }
        .animation(.easeInOut(duration: 0.35), value: router.destination)
    }
}
