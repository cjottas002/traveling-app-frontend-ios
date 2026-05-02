import SwiftUI

/// Tertiary "ghost" button for inline text actions such as _Forgot password?_
/// or _Don't have an account? Sign up_. Borderless, transparent background,
/// fills the available width so both taps are equally large and aligned.
///
/// Uses `AppDimens.minTouchTarget` to guarantee the 44pt HIG tap area even
/// when the label itself is small.
struct AppLinkButton: View {
    @Environment(\.appColors) private var colors

    let titleKey: LocalizedStringKey
    var color: Color? = nil
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(titleKey)
                .font(AppTypography.bodyMedium)
                .foregroundStyle(color ?? colors.onBackground)
                .frame(maxWidth: .infinity, minHeight: AppDimens.minTouchTarget)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}

#Preview("App Link Button") {
    VStack(spacing: AppSpacing.sm) {
        AppLinkButton(titleKey: "forgot_password") {}
        AppLinkButton(titleKey: "create_account_text") {}
    }
    .padding()
    .travelingAppTheme()
}
