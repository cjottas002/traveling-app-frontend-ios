import SwiftUI

/// Boton ghost para acciones inline tipo _¿Sin cuenta? Registrate_ o
/// _¿Olvidaste tu contraseña?_. Sin fondo ni borde, ocupa todo el ancho
/// disponible y garantiza el touch target HIG de 44pt aunque el label sea
/// pequeño. El color por defecto es `tint` (la "system blue" Meridian
/// = ink-3); las pantallas que vivan sobre fondos oscuros pueden pasar un
/// `color` explicito.
struct TravelLinkButton: View {
    @Environment(\.appColors) private var colors

    let titleKey: LocalizedStringKey
    var color: Color? = nil
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(titleKey)
                .font(AppTypography.chromeLink)
                .foregroundStyle(color ?? colors.tint)
                .frame(maxWidth: .infinity, minHeight: AppDimens.minTouchTarget)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}

#Preview("App Link Button") {
    VStack(spacing: AppSpacing.sm) {
        TravelLinkButton(titleKey: "forgot_password") {}
        TravelLinkButton(titleKey: "create_account_text") {}
    }
    .padding()
    .travelingAppTheme()
}
