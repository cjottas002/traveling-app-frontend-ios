import SwiftUI

/// Root container that swaps the visible feature based on the `AppRouter`
/// state. Mirrors the Android `NavHost` inside `NavManager`: the first time
/// the app runs it enters at `Splash` and decides `OnBoarding` / `Login`
/// from there; on subsequent launches, once onboarding is complete, it goes
/// straight to `Login`.
struct AppRootView: View {
    @Environment(AppRouter.self) private var router
    @Environment(OnboardingStorage.self) private var onboardingStorage
    @Environment(\.appColors) private var colors

    var body: some View {
        ZStack {
            colors.background.ignoresSafeArea()

            switch router.destination {
            case .splash:
                SplashView {
                    if onboardingStorage.hasSeenOnboarding {
                        router.go(to: .login)
                    } else {
                        router.go(to: .onboarding)
                    }
                }
                .transition(.opacity)

            case .onboarding:
                OnboardingView()
                    .transition(.opacity)

            case .login:
                LoginView()
                    .transition(.opacity)

            case .home:
                HomePlaceholderView()
                    .transition(.opacity)
            }
        }
        .animation(.easeInOut(duration: 0.35), value: router.destination)
    }
}
