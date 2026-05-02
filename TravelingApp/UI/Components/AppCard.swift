import SwiftUI

/// Global card container. Any feature that needs "a rounded surface with
/// content inside" should wrap its content in `AppCard` rather than building
/// its own `RoundedRectangle` + `.background` combo.
///
/// Preset values come from `AppDimens` / `AppRadius`, so tuning them once
/// here (or there) instantly updates every screen in the app.
///
/// The `style` parameter lets a screen pick the right background for its
/// context:
///
/// * `.surface` — opaque `surface` color, the default for cards on a plain
///    background (lists, settings, forms over a light screen).
/// * `.material` — translucent `.ultraThinMaterial`, ideal when the card
///    sits on top of a photo/hero image (login, onboarding, details).
/// * `.elevated` — opaque `surface` with a subtle shadow, for floating
///    cards in lists or dashboards.
struct AppCard<Content: View>: View {
    enum Style {
        case surface
        case material
        case elevated
    }

    @Environment(\.appColors) private var colors

    var style: Style = .surface
    var padding: CGFloat = AppDimens.cardPadding
    var cornerRadius: CGFloat = AppRadius.xl
    @ViewBuilder var content: () -> Content

    var body: some View {
        content()
            .padding(padding)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(background)
    }

    @ViewBuilder
    private var background: some View {
        let shape = RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
        switch style {
        case .surface:
            shape.fill(colors.surface)
        case .material:
            shape.fill(.ultraThinMaterial)
        case .elevated:
            shape
                .fill(colors.surface)
                .shadow(color: .black.opacity(0.08), radius: AppElevation.lg, x: 0, y: 2)
        }
    }
}

#Preview("App Card") {
    VStack(spacing: AppDimens.sectionSpacing) {
        AppCard {
            VStack(alignment: .leading, spacing: AppDimens.cardSpacing) {
                AppText(key: "login", style: AppTypography.titleMedium)
                AppText(key: "onboarding1_main_text", style: AppTypography.bodyMedium)
            }
        }
        AppCard(style: .elevated) {
            AppText(key: "onboarding2_title", style: AppTypography.titleMedium)
        }
    }
    .padding(AppDimens.screenPadding)
    .travelingAppTheme()
}
