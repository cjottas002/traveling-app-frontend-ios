import SwiftUI

struct LoginScreen: View {
    @Environment(AppRouter.self) private var router
    @Environment(\.appColors) private var colors
    @State private var viewModel: AuthViewModel
    @State private var showAvailableSoon = false
    @State private var showRegister = false

    init(viewModel: AuthViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        NavigationStack {
            AuthLayoutView(titleKey: "login") {
                form

                TravelLinkButton(titleKey: "forgot_password", color: colors.bone.opacity(0.9)) {
                    showAvailableSoon = true
                }
                TravelLinkButton(titleKey: "create_account_text", color: colors.bone) {
                    viewModel.startRegistration()
                    showRegister = true
                }
            }
            .toolbar(.hidden, for: .navigationBar)
            .navigationDestination(isPresented: $showRegister) {
                RegisterScreen(viewModel: viewModel)
            }
        }
        .alert("itd_available_soon", isPresented: $showAvailableSoon) {
            Button("OK", role: .cancel) {}
        }
    }

    private var form: some View {
        TravelCard {
            VStack(spacing: AppLayout.cardSpacing) {
                if viewModel.isRegistered {
                    AuthMessageView(text: Text("register_success"), isError: false)
                }

                TravelTextField(
                    labelKey: "username",
                    text: $viewModel.username,
                    contentType: .username,
                    leadingSystemImage: "person"
                )

                TravelTextField(
                    labelKey: "password",
                    text: $viewModel.password,
                    isPassword: true,
                    contentType: .password,
                    leadingSystemImage: "lock"
                )

                if let errorMessage = viewModel.errorMessage {
                    AuthMessageView(text: Text(verbatim: errorMessage))
                }

                TravelPrimaryButton(
                    titleKey: "login",
                    isEnabled: viewModel.isLoginEnabled && !viewModel.isLoading
                ) {
                    Task {
                        if await viewModel.login() { router.go(to: .home) }
                    }
                }
                .padding(.top, AppSpacing.xs)
            }
        }
    }
}

#Preview("Login") {
    LoginScreen(viewModel: AppDependencies().makeAuthViewModel())
        .environment(AppRouter())
        .travelingAppTheme()
}
