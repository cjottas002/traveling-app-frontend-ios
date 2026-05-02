import SwiftUI

/// Marca editorial vertical que vive en el splash: punto cuadrado ember +
/// "Traveling" en Bricolage 48pt 500 + tag mono (ej. "— SINCE 2026").
///
/// El punto es **cuadrado**, no redondo — es la firma grafica de Meridian.
/// La marca aguanta el silencio: nunca se acompaña de spinners ni loaders.
struct TravelBrandMark: View {
    @Environment(\.appColors) private var colors

    /// Tamaño del titular "Traveling" en pt. Por defecto 48 (splash).
    var titleSize: CGFloat = 48
    /// Lado del cuadrado ember en pt. La spec usa 14 para titulo 48.
    var dotSize: CGFloat = 14
    /// Hueco entre dot y titulo (margin-bottom del dot en la spec).
    var dotSpacing: CGFloat = 18
    /// Hueco entre titulo y tag (margin-top del tag en la spec).
    var tagSpacing: CGFloat = 12
    /// Tag opcional bajo el titulo.
    var tagKey: LocalizedStringKey? = nil
    /// Color del titulo y tag. Por defecto `bone` (sobre fondo ink).
    var foreground: Color? = nil

    var body: some View {
        let fg = foreground ?? colors.bone
        let titleTracking = -0.025 * titleSize    // -0.025em sobre el titular
        let tagFontSize: CGFloat = 10
        let tagTracking: CGFloat = 0.22 * tagFontSize

        VStack(spacing: 0) {
            Rectangle()
                .fill(colors.ember)
                .frame(width: dotSize, height: dotSize)
                .padding(.bottom, dotSpacing)

            Text("app_name")
                .font(Font.custom(AppFontFamily.Bricolage.medium, size: titleSize))
                .tracking(titleTracking)
                .foregroundStyle(fg)

            if let tagKey {
                Text(tagKey)
                    .font(Font.custom(AppFontFamily.JetBrainsMono.regular, size: tagFontSize))
                    .tracking(tagTracking)
                    .textCase(.uppercase)
                    .foregroundStyle(fg.opacity(0.5))
                    .padding(.top, tagSpacing)
            }
        }
        .multilineTextAlignment(.center)
    }
}

#Preview("Brand Mark") {
    ZStack {
        MeridianColor.ink.ignoresSafeArea()
        TravelBrandMark(tagKey: "splash_tag")
    }
    .travelingAppTheme()
}
