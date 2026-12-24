import SwiftUI

struct LoginScreen: View {
    @Environment(AppRouter.self) private var router
    @Environment(\.appColors) private var colors
    @State private var viewModel: AuthViewModel
    @State private var showAvailableSoon = false

    init(viewModel: AuthViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        GeometryReader { proxy in
            // El teclado reduce `proxy`: el formulario se centra en lo que queda
            // y, si no cabe, se puede desplazar.
            ScrollView {
                form
                    .padding(.horizontal, AppLayout.screenHorizontal)
                    .frame(maxWidth: .infinity, minHeight: proxy.size.height)
            }
            .scrollBounceBehavior(.basedOnSize)
        }
        .background { background }
        .alert("itd_available_soon", isPresented: $showAvailableSoon) {
            Button("OK", role: .cancel) {}
        }
    }

    private var background: some View {
        GeometryReader { proxy in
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
            }
        }
        .ignoresSafeArea()
    }

    private var form: some View {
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
                        contentType: .username,
                        leadingSystemImage: "person"
                    )

                    TravelTextField(
                        labelKey: "password",
                        text: Binding(get: { viewModel.password }, set: { viewModel.password = $0 }),
                        isPassword: true,
                        contentType: .password,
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
    }
}

#Preview("Login") {
    LoginScreen(viewModel: AppDependencies().makeAuthViewModel())
        .environment(AppRouter())
        .travelingAppTheme()
}
