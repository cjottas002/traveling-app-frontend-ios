import SwiftUI

struct OnboardingScreen: View {
    @Environment(AppRouter.self) private var router
    @Environment(OnboardingStorage.self) private var onboardingStorage
    @State private var viewModel = OnboardingViewModel()

    var body: some View {
        TabView(selection: Binding(
            get: { viewModel.currentPage },
            set: { viewModel.currentPage = $0 }
        )) {
            ForEach(Array(viewModel.pages.enumerated()), id: \.element.id) { index, page in
                OnboardingPageView(
                    page: page,
                    isFirstPage: index == 0,
                    isLastPage: index == viewModel.pages.count - 1,
                    currentIndex: index,
                    pageCount: viewModel.pages.count,
                    onNext: { withAnimation { viewModel.next() } },
                    onSkip: { finishOnboarding() },
                    onLogin: { finishOnboarding() }
                )
                .tag(index)
            }
        }
        .tabViewStyle(.page(indexDisplayMode: .never))
        // Sin ignoresSafeArea: cada pagina dibuja la foto via .background y
        // expone su contenido respetando los insets del sistema.
    }

    private func finishOnboarding() {
        onboardingStorage.hasSeenOnboarding = true
        router.go(to: .login)
    }
}

#Preview("Onboarding Flow") {
    OnboardingScreen()
        .environment(AppRouter())
        .environment(OnboardingStorage())
        .travelingAppTheme()
}
