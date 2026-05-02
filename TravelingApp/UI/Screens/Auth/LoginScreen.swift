import SwiftUI

struct LoginScreen: View {
    @Environment(AppRouter.self) private var router
    @Environment(\.appColors) private var colors
    @State private var viewModel = AuthViewModel()
    @State private var showAvailableSoon = false

    var body: some View {
        GeometryReader { proxy in
            let contentWidth = proxy.size.width - AppLayout.screenHorizontal * 2

            ZStack {
                Image("login_nomads_city_tour")
                    .resizable()
                    .scaledToFill()
                    .frame(width: proxy.size.width, height: proxy.size.height)
                    .clipped()

                LinearGradient(
                    colors: [
                        colors.ink.opacity(0.2),
                        colors.ink.opacity(0.55),
                        colors.ink.opacity(0.95)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )

                VStack(alignment: .leading, spacing: AppLayout.cardSpacing) {
                    Text("login")
                        .font(AppTypography.displayAuth)
                        .tracking(AppTracking.displayTight)
                        .foregroundStyle(colors.bone)

                    TravelCard {
                        VStack(spacing: AppLayout.cardSpacing) {
                            TravelTextField(
                                labelKey: "username",
                                text: Binding(get: { viewModel.username }, set: { viewModel.username = $0 }),
                                leadingSystemImage: "person"
                            )

                            TravelTextField(
                                labelKey: "password",
                                text: Binding(get: { viewModel.password }, set: { viewModel.password = $0 }),
                                isPassword: true,
                                leadingSystemImage: "lock"
                            )

                            if let errorMessage = viewModel.errorMessage {
                                Text(errorMessage)
                                    .font(AppTypography.chromeHelp)
                                    .foregroundStyle(colors.destructive)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                            }

                            TravelPrimaryButton(
                                titleKey: "login",
                                isEnabled: viewModel.isLoginEnabled && !viewModel.isLoading
                            ) {
                                Task {
                                    let ok = await viewModel.login()
                                    if ok { router.go(to: .home) }
                                }
                            }
                            .padding(.top, AppSpacing.xs)
                        }
                    }

                    TravelLinkButton(titleKey: "forgot_password", color: colors.bone.opacity(0.9)) {
                        showAvailableSoon = true
                    }
                    TravelLinkButton(titleKey: "create_account_text", color: colors.bone) {
                        showAvailableSoon = true
                    }
                }
                .frame(width: contentWidth, alignment: .leading)
            }
            .frame(width: proxy.size.width, height: proxy.size.height)
        }
        .ignoresSafeArea()
        .alert("itd_available_soon", isPresented: $showAvailableSoon) {
            Button("OK", role: .cancel) {}
        }
    }
}

#Preview("Login") {
    LoginScreen()
        .environment(AppRouter())
        .travelingAppTheme()
}
