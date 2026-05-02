import SwiftUI

/// Outlined secondary button. Matches `TravelSecondaryButton` on Android:
/// container = `surface`, content = `primary`, outline border, radius 12.
struct SecondaryButton: View {
    @Environment(\.appColors) private var colors

    let titleKey: LocalizedStringKey
    var isEnabled: Bool = true
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(titleKey)
                .font(AppTypography.labelLarge)
                .foregroundStyle(isEnabled ? colors.primary : colors.onSurface.opacity(0.4))
                .frame(maxWidth: .infinity)
                .frame(height: AppDimens.buttonHeight)
                .background(
                    RoundedRectangle(cornerRadius: AppRadius.md)
                        .fill(colors.surface)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: AppRadius.md)
                        .stroke(colors.outline, lineWidth: 1)
                )
        }
        .disabled(!isEnabled)
        .buttonStyle(.plain)
    }
}

#Preview("Secondary Button") {
    VStack(spacing: AppSpacing.md) {
        SecondaryButton(titleKey: "skip") {}
        SecondaryButton(titleKey: "skip", isEnabled: false) {}
    }
    .padding()
    .travelingAppTheme()
}
