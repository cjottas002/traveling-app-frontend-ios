import SwiftUI

/// Filled call-to-action button. Matches `TravelPrimaryButton` on Android:
/// container = `colorScheme.secondary` (coral), content = `onSecondary`,
/// height 48, radius 12.
struct PrimaryButton: View {
    @Environment(\.appColors) private var colors

    let titleKey: LocalizedStringKey
    var isEnabled: Bool = true
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(titleKey)
                .font(AppTypography.labelLarge)
                .foregroundStyle(isEnabled ? colors.onSecondary : colors.onSecondary.opacity(0.4))
                .frame(maxWidth: .infinity)
                .frame(height: AppDimens.buttonHeight)
                .background(
                    RoundedRectangle(cornerRadius: AppRadius.md)
                        .fill(isEnabled ? colors.secondary : colors.secondary.opacity(0.4))
                )
        }
        .disabled(!isEnabled)
        .buttonStyle(.plain)
    }
}

#Preview("Primary Button") {
    VStack(spacing: AppSpacing.md) {
        PrimaryButton(titleKey: "login") {}
        PrimaryButton(titleKey: "login", isEnabled: false) {}
    }
    .padding()
    .travelingAppTheme()
}
