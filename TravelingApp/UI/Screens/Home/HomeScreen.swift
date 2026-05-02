import SwiftUI

/// Pantalla provisional que se muestra tras un login exitoso. Sera
/// sustituida cuando se implemente el feature Home real (large title,
/// segmented control, featured card, lista de items, tab bar Meridian).
struct HomeScreen: View {
    @Environment(\.appColors) private var colors

    var body: some View {
        ZStack {
            colors.ink.ignoresSafeArea()
            VStack(spacing: AppSpacing.md) {
                Image(systemName: "airplane")
                    .font(.system(size: 64))
                    .foregroundStyle(colors.bone)
                TravelText(
                    key: "app_name",
                    style: AppTypography.displayLargeTitle,
                    color: colors.bone
                )
            }
        }
    }
}

#Preview("Home Placeholder") {
    HomeScreen()
        .travelingAppTheme()
}
