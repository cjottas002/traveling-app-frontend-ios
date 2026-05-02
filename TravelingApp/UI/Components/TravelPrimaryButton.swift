import SwiftUI

/// CTA principal del sistema Meridian. Tiene dos variantes:
///
/// * `.ink` — fondo `ink` con texto `bone`. Es el primario "serio" usado en
///   los flujos de auth (login, register, forgot password) y en el resumen
///   final de booking. Es la opcion por defecto (`TravelPrimaryButton(...)`).
/// * `.ember` — fondo `ember` con texto blanco. Es el primario "energetico"
///   reservado para el onboarding (Continuar / Iniciar sesion) y para el
///   CTA "Reservar" sobre el hero del hotel detail.
///
/// Geometria HIG: 50pt de alto, radio 14pt, sin sombra.
struct TravelPrimaryButton: View {
    enum Variant { case ink, ember }

    @Environment(\.appColors) private var colors

    let titleKey: LocalizedStringKey
    var variant: Variant = .ink
    var isEnabled: Bool = true
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(titleKey)
                .font(AppTypography.chromeButton)
                .foregroundStyle(currentForeground)
                .frame(maxWidth: .infinity)
                .frame(height: AppDimens.buttonHeight)
                .background(
                    RoundedRectangle(cornerRadius: AppRadius.xl, style: .continuous)
                        .fill(currentBackground)
                )
        }
        .disabled(!isEnabled)
        .buttonStyle(.plain)
    }

    /// Usamos un par de colores HIG explicito para el disabled (fondo gris
    /// `tertiaryFill` + texto `secondaryLabel`) en vez de multiplicar la
    /// version activa por 0.4: ese truco se ve regular sobre superficies
    /// claras (queda un blob fantasma con texto medio borrado).
    private var currentBackground: Color {
        guard isEnabled else { return colors.tertiaryFill }
        switch variant {
        case .ink:   return colors.ink
        case .ember: return colors.ember
        }
    }

    private var currentForeground: Color {
        guard isEnabled else { return colors.secondaryLabel }
        switch variant {
        case .ink:   return colors.bone
        case .ember: return .white
        }
    }
}

#Preview("Primary Button") {
    VStack(spacing: AppSpacing.md) {
        TravelPrimaryButton(titleKey: "login") {}
        TravelPrimaryButton(titleKey: "login", isEnabled: false) {}
        TravelPrimaryButton(titleKey: "login", variant: .ember) {}
        TravelPrimaryButton(titleKey: "login", variant: .ember, isEnabled: false) {}
    }
    .padding()
    .travelingAppTheme()
}
