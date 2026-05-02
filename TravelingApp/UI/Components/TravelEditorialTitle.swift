import SwiftUI

/// Titular editorial Meridian: dos partes que fluyen como un solo parrafo,
/// la primera en Bricolage Medium con el color principal, la segunda en
/// Bricolage Italic con color **ember** para marcar la palabra-acento.
///
/// Replica el patron del HTML de Meridian:
///
/// ```html
/// <h1>Reserva con<br><em>sentido.</em></h1>
/// ```
///
/// El `tracking` por defecto sale de la regla `-0.025em` que usa el
/// sistema en todos los display, calculado a partir del `size`.
struct TravelEditorialTitle: View {
    @Environment(\.appColors) private var colors

    let leadKey: LocalizedStringKey
    let emphasisKey: LocalizedStringKey
    /// Tamaño en pt. 38 para auth/onboarding, 36 para booking, 34 large
    /// title, 32 hotel hero, 48 splash variant.
    var size: CGFloat = 38
    var leadColor: Color? = nil
    var emphasisColor: Color? = nil
    var alignment: TextAlignment = .leading

    var body: some View {
        let leadFont = Font.custom(AppFontFamily.Bricolage.medium, size: size)
        let emphasisFont = Font.custom(AppFontFamily.Bricolage.regularItalic, size: size)
        let leadFg = leadColor ?? colors.bone
        let emphasisFg = emphasisColor ?? colors.ember
        let tracking = -0.025 * size

        // El espacio entre las dos partes lleva la fuente del lead (y un
        // salto de linea en el HTML original — aqui dejamos que SwiftUI
        // decida cuando partir segun el ancho disponible).
        (
            Text(leadKey)
                .font(leadFont)
                .foregroundStyle(leadFg)
            + Text(verbatim: " ")
                .font(leadFont)
            + Text(emphasisKey)
                .font(emphasisFont)
                .foregroundStyle(emphasisFg)
        )
        .tracking(tracking)
        .multilineTextAlignment(alignment)
        .lineLimit(nil)
        .fixedSize(horizontal: false, vertical: true)
    }
}

#Preview("Editorial Title") {
    ZStack {
        MeridianColor.ink.ignoresSafeArea()
        VStack(alignment: .leading, spacing: AppSpacing.lg) {
            TravelEditorialTitle(leadKey: "onboarding1_title_lead",
                           emphasisKey: "onboarding1_title_emphasis")
            TravelEditorialTitle(leadKey: "onboarding2_title_lead",
                           emphasisKey: "onboarding2_title_emphasis")
            TravelEditorialTitle(leadKey: "onboarding3_title_lead",
                           emphasisKey: "onboarding3_title_emphasis")
        }
        .padding(AppLayout.onboardingHorizontal)
    }
    .travelingAppTheme()
}
