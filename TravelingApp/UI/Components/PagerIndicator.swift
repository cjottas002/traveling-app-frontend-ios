import SwiftUI

/// Animated page indicator matching the Android `PagerIndicator`:
/// - Selected: 28pt wide pill
/// - Unselected: 10pt wide circle
/// - Height: 10pt
/// - Animates width + color over ~300ms
struct PagerIndicator: View {
    @Environment(\.appColors) private var colors

    let pageCount: Int
    let currentPage: Int
    var activeColor: Color? = nil
    var inactiveColor: Color? = nil

    var body: some View {
        HStack(spacing: AppSpacing.sm) {
            ForEach(0..<pageCount, id: \.self) { index in
                let isSelected = index == currentPage
                Capsule()
                    .fill(isSelected
                          ? (activeColor ?? colors.primary)
                          : (inactiveColor ?? colors.outlineVariant))
                    .frame(width: isSelected ? 28 : 10, height: 10)
                    .animation(.easeInOut(duration: 0.3), value: currentPage)
            }
        }
    }
}

#Preview("Pager Indicator") {
    VStack(spacing: AppSpacing.lg) {
        PagerIndicator(pageCount: 3, currentPage: 0)
        PagerIndicator(pageCount: 3, currentPage: 1)
        PagerIndicator(pageCount: 3, currentPage: 2)
    }
    .padding()
    .travelingAppTheme()
}
