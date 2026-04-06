import SwiftUI

/// Temporary landing screen shown after a successful login. Will be replaced
/// once the Home feature is implemented.
struct HomePlaceholderView: View {
    @Environment(\.appColors) private var colors

    var body: some View {
        ZStack {
            colors.primary.ignoresSafeArea()
            VStack(spacing: AppSpacing.md) {
                Image(systemName: "airplane")
                    .font(.system(size: 64))
                    .foregroundStyle(colors.onPrimary)
                AppText(
                    key: "app_name",
                    style: AppTypography.titleLarge,
                    color: colors.onPrimary
                )
            }
        }
    }
}

#Preview("Home Placeholder") {
    HomePlaceholderView()
        .travelingAppTheme()
}
