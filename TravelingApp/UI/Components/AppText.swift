import SwiftUI

/// Thin wrapper over `Text` that binds to the Material typography + color
/// scheme so screens read the same as the Android `AppText` composable.
struct AppText: View {
    @Environment(\.appColors) private var colors

    let key: LocalizedStringKey
    var style: Font = AppTypography.bodyLarge
    var color: Color? = nil
    var alignment: TextAlignment = .leading

    var body: some View {
        Text(key)
            .font(style)
            .multilineTextAlignment(alignment)
            .foregroundStyle(color ?? colors.onBackground)
    }
}

#Preview("App Text") {
    VStack(alignment: .leading, spacing: AppSpacing.sm) {
        AppText(key: "login", style: AppTypography.headlineMedium)
        AppText(key: "onboarding1_title", style: AppTypography.titleLarge)
        AppText(key: "onboarding1_main_text", style: AppTypography.bodyLarge)
    }
    .padding()
    .travelingAppTheme()
}
