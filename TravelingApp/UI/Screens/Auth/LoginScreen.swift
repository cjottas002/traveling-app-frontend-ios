import SwiftUI

struct LoginScreen: View {
    @Environment(AppRouter.self) private var router
    @Environment(\.appColors) private var colors
    @State private var viewModel = AuthViewModel()
    @State private var showAvailableSoon = false

    var body: some View {
        GeometryReader { proxy in
            let contentWidth = proxy.size.width - AppDimens.screenPadding * 2

            ZStack {
                Image("login_nomads_city_tour")
                    .resizable()
                    .scaledToFill()
                    .frame(width: proxy.size.width, height: proxy.size.height)
                    .clipped()

                LinearGradient(
                    colors: [
                        Color.black.opacity(0.2),
                        Color.black.opacity(0.45),
                        Color.black.opacity(0.85)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )

                VStack(alignment: .leading, spacing: AppDimens.cardSpacing) {
                    Text("login")
                        .font(AppTypography.headlineLarge)
                        .foregroundStyle(.white)

                    AppCard(style: .surface) {
                        VStack(spacing: AppDimens.cardSpacing) {
                            AppTextField(
                                labelKey: "username",
                                text: Binding(get: { viewModel.username }, set: { viewModel.username = $0 }),
                                leadingSystemImage: "person"
                            )

                            AppTextField(
                                labelKey: "password",
                                text: Binding(get: { viewModel.password }, set: { viewModel.password = $0 }),
                                isPassword: true,
                                leadingSystemImage: "lock"
                            )

                            if let errorMessage = viewModel.errorMessage {
                                Text(errorMessage)
                                    .font(AppTypography.bodySmall)
                                    .foregroundStyle(colors.error)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                            }

                            PrimaryButton(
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

                    AppLinkButton(titleKey: "forgot_password", color: .white.opacity(0.9)) {
                        showAvailableSoon = true
                    }
                    AppLinkButton(titleKey: "create_account_text", color: .white) {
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
