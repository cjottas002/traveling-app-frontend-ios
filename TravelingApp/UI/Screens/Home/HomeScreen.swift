import SwiftUI

struct HomeScreen: View {
    @Environment(AppRouter.self) private var router
    @Environment(\.appColors) private var colors
    @State private var viewModel: HomeViewModel

    init(viewModel: HomeViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        ZStack {
            colors.ink.ignoresSafeArea()

            VStack(spacing: AppSpacing.md) {
                Image(systemName: "airplane")
                    .font(.system(size: 64))
                    .foregroundStyle(colors.bone)
                    .accessibilityHidden(true)
                TravelText(
                    key: "app_name",
                    style: AppTypography.displayLargeTitle,
                    color: colors.bone
                )
                Text(verbatim: viewModel.username)
                    .font(AppTypography.bodyLead)
                    .foregroundStyle(colors.bone.opacity(0.7))
            }
        }
        .safeAreaInset(edge: .bottom) {
            TravelSecondaryButton(titleKey: "logout", onDark: true) {
                viewModel.logout()
                router.go(to: .login)
            }
            .padding(.horizontal, AppLayout.screenHorizontal)
            .padding(.bottom, AppSpacing.md)
        }
    }
}

#Preview("Home Placeholder") {
    HomeScreen(viewModel: AppDependencies().makeHomeViewModel())
        .environment(AppRouter())
        .travelingAppTheme()
}
