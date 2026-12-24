import SwiftUI

/// Contenedor raiz: muestra la pantalla que indica `AppRouter`. Tras el
/// `Splash` va al `Onboarding` la primera vez, a `Home` si queda una sesion
/// valida y, si no, al `Login`.
struct AppRootView: View {
    let dependencies: AppDependencies

    @Environment(AppRouter.self) private var router
    @Environment(OnboardingStorage.self) private var onboardingStorage
    @Environment(\.appColors) private var colors

    var body: some View {
        ZStack {
            colors.paper.ignoresSafeArea()

            switch router.destination {
            case .splash:
                SplashScreen {
                    router.go(to: firstDestination)
                }
                .transition(.opacity)

            case .onboarding:
                OnboardingScreen()
                    .transition(.opacity)

            case .login:
                LoginScreen(viewModel: dependencies.makeAuthViewModel())
                    .transition(.opacity)

            case .home:
                HomeScreen(viewModel: dependencies.makeHomeViewModel())
                    .transition(.opacity)
            }
        }
        .animation(.easeInOut(duration: 0.35), value: router.destination)
    }

    private var firstDestination: AppRouter.Destination {
        guard onboardingStorage.hasSeenOnboarding else { return .onboarding }
        return dependencies.restoreSession() == nil ? .login : .home
    }
}
