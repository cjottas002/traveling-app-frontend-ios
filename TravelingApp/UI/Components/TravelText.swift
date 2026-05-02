import SwiftUI

/// Wrapper sobre `Text` que aplica los roles tipograficos Meridian y el
/// color por defecto (`char` — el texto principal sobre `paper`). Evita que
/// las pantallas llamen a `.font(.system(...))` o usen colores SwiftUI
/// crudos: todo el texto pasa por aqui o por uno de los wrappers
/// editoriales que se construiran sobre esto.
struct TravelText: View {
    @Environment(\.appColors) private var colors

    let key: LocalizedStringKey
    var style: Font = AppTypography.bodyDefault
    var color: Color? = nil
    var alignment: TextAlignment = .leading
    var tracking: CGFloat = 0

    var body: some View {
        Text(key)
            .font(style)
            .tracking(tracking)
            .multilineTextAlignment(alignment)
            .foregroundStyle(color ?? colors.char)
    }
}

#Preview("App Text") {
    VStack(alignment: .leading, spacing: AppSpacing.sm) {
        TravelText(key: "login", style: AppTypography.displayAuth)
        TravelText(key: "onboarding1_title", style: AppTypography.displayCardTitle)
        TravelText(key: "onboarding1_main_text", style: AppTypography.bodyDefault)
    }
    .padding()
    .travelingAppTheme()
}
