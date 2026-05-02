import SwiftUI

/// CTA secundario del sistema Meridian. Fondo `tertiaryFill` (gris suave
/// HIG, ~12% de opacidad), texto `ink`, mismo gabarito que el primario
/// (50pt alto, radio 14pt). Sin outline. Aparece junto al primario en
/// pantallas como "Booking confirmed" ("Ver detalle" + "Inicio →").
struct TravelSecondaryButton: View {
    @Environment(\.appColors) private var colors

    let titleKey: LocalizedStringKey
    var isEnabled: Bool = true
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(titleKey)
                .font(AppTypography.chromeButton)
                .foregroundStyle(colors.ink.opacity(isEnabled ? 1 : 0.4))
                .frame(maxWidth: .infinity)
                .frame(height: AppDimens.buttonHeight)
                .background(
                    RoundedRectangle(cornerRadius: AppRadius.xl, style: .continuous)
                        .fill(colors.tertiaryFill)
                )
        }
        .disabled(!isEnabled)
        .buttonStyle(.plain)
    }
}

#Preview("Secondary Button") {
    VStack(spacing: AppSpacing.md) {
        TravelSecondaryButton(titleKey: "skip") {}
        TravelSecondaryButton(titleKey: "skip", isEnabled: false) {}
    }
    .padding()
    .travelingAppTheme()
}
