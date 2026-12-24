import SwiftUI

/// Al crear la cuenta vuelve al login, con los datos ya rellenos.
struct RegisterScreen: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.appColors) private var colors
    @Bindable var viewModel: AuthViewModel

    var body: some View {
        AuthLayoutView(titleKey: "register") {
            TravelCard {
                VStack(spacing: AppLayout.cardSpacing) {
                    fields

                    Toggle("register_accept_terms", isOn: $viewModel.hasAcceptedTerms)
                        .font(AppTypography.chromeHelp)
                        .foregroundStyle(colors.char)
                        .tint(colors.tint)

                    if let errorMessage = viewModel.errorMessage {
                        AuthMessageView(text: Text(verbatim: errorMessage))
                    }

                    TravelPrimaryButton(
                        titleKey: "register",
                        isEnabled: viewModel.isRegisterEnabled && !viewModel.isLoading
                    ) {
                        Task {
                            if await viewModel.register() { dismiss() }
                        }
                    }
                }
            }
        }
        .toolbarBackground(.hidden, for: .navigationBar)
        .onDisappear { viewModel.errorMessage = nil }
    }

    @ViewBuilder
    private var fields: some View {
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
            contentType: .newPassword,
            leadingSystemImage: "lock"
        )
        if viewModel.showsPasswordRules {
            AuthMessageView(text: Text("register_password_rules"))
        }

        TravelTextField(
            labelKey: "confirm_password",
            text: $viewModel.confirmPassword,
            isPassword: true,
            contentType: .newPassword,
            leadingSystemImage: "lock"
        )
        if viewModel.showsPasswordMismatch {
            AuthMessageView(text: Text("register_passwords_dont_match"))
        }
    }
}

#Preview("Register") {
    NavigationStack {
        RegisterScreen(viewModel: AppDependencies().makeAuthViewModel())
    }
    .travelingAppTheme()
}
