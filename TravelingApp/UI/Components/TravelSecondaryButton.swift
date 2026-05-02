import SwiftUI

/// CTA secundario. Mismo gabarito que el primario (50pt alto, radio 14pt).
///
/// * Modo claro (default): fondo `tertiaryFill` HIG, texto `ink`, sin
///   outline. Aparece en pantallas como "Booking confirmed".
/// * Modo `onDark = true`: para usar sobre hero oscuro (onboarding,
///   detalle de hotel). Fondo transparente, borde 1.5pt y texto en `bone`
///   semi-translucido para que se lea sin pelearse con la foto.
struct TravelSecondaryButton: View {
    @Environment(\.appColors) private var colors

    let titleKey: LocalizedStringKey
    var isEnabled: Bool = true
    var onDark: Bool = false
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(titleKey)
                .font(AppTypography.chromeButton)
                .foregroundStyle(foreground.opacity(isEnabled ? 1 : 0.4))
                .frame(maxWidth: .infinity)
                .frame(height: AppDimens.buttonHeight)
                .background(
                    ZStack {
                        RoundedRectangle(cornerRadius: AppRadius.xl, style: .continuous)
                            .fill(background)
                        if onDark {
                            RoundedRectangle(cornerRadius: AppRadius.xl, style: .continuous)
                                .stroke(colors.bone.opacity(0.35), lineWidth: 1.5)
                        }
                    }
                )
        }
        .disabled(!isEnabled)
        .buttonStyle(.plain)
    }

    private var foreground: Color {
        onDark ? colors.bone.opacity(0.85) : colors.ink
    }

    private var background: Color {
        onDark ? .clear : colors.tertiaryFill
    }
}

#Preview("Secondary Button") {
    VStack(spacing: AppSpacing.md) {
        TravelSecondaryButton(titleKey: "skip") {}
        TravelSecondaryButton(titleKey: "skip", isEnabled: false) {}
        TravelSecondaryButton(titleKey: "skip", onDark: true) {}
            .padding()
            .background(MeridianColor.ink)
    }
    .padding()
    .travelingAppTheme()
}
