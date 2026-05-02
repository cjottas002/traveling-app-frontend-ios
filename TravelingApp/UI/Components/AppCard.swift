import SwiftUI

/// Tarjeta del patron `insetGrouped` de Meridian: fondo `surfaceCard`
/// (blanco en light, raised en dark), radio 12pt, padding interno 16pt y
/// sombra muy suave (`AppShadow.sm`). Cualquier feature que necesite "una
/// superficie elevada con contenido dentro" usa este wrapper en vez de
/// componer un `RoundedRectangle` a mano.
///
/// Para superficies translucidas sobre hero (toolbar blur, pill flotante)
/// hay que usar `.background(.ultraThinMaterial)` directamente: no es esta
/// tarjeta.
struct AppCard<Content: View>: View {
    @Environment(\.appColors) private var colors

    var padding: CGFloat = AppLayout.cardPadding
    var cornerRadius: CGFloat = AppRadius.lg
    @ViewBuilder var content: () -> Content

    var body: some View {
        content()
            .padding(padding)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(colors.surfaceCard)
            )
            .appShadow(.sm)
    }
}

#Preview("App Card") {
    VStack(spacing: AppLayout.sectionSpacing) {
        AppCard {
            VStack(alignment: .leading, spacing: AppLayout.cardSpacing) {
                AppText(key: "login", style: AppTypography.displayCardTitle)
                AppText(key: "onboarding1_main_text", style: AppTypography.bodyDefault)
            }
        }
        AppCard {
            AppText(key: "onboarding2_title", style: AppTypography.displayCardTitle)
        }
    }
    .padding(AppLayout.screenHorizontal)
    .travelingAppTheme()
}
