import SwiftUI

/// Indicador de pagina del onboarding Meridian:
/// - Activo: pill 22 × 6, radio 4, color `ember`.
/// - Inactivo: punto 6 × 6 redondo, color `separator` (sobre paper) o
///   bone tintado al pasar `inactiveColor` explicito (sobre hero ink).
/// Anima ancho y color en ~300 ms.
struct TravelPagerIndicator: View {
    @Environment(\.appColors) private var colors

    let pageCount: Int
    let currentPage: Int
    var activeColor: Color? = nil
    var inactiveColor: Color? = nil

    var body: some View {
        HStack(spacing: AppSpacing.sm) {
            ForEach(0..<pageCount, id: \.self) { index in
                let isSelected = index == currentPage
                RoundedRectangle(cornerRadius: 4, style: .continuous)
                    .fill(isSelected
                          ? (activeColor ?? colors.ember)
                          : (inactiveColor ?? colors.separator))
                    .frame(width: isSelected ? 22 : 6, height: 6)
                    .animation(.easeInOut(duration: 0.3), value: currentPage)
            }
        }
    }
}

#Preview("Pager Indicator") {
    VStack(spacing: AppSpacing.lg) {
        TravelPagerIndicator(pageCount: 3, currentPage: 0)
        TravelPagerIndicator(pageCount: 3, currentPage: 1)
        TravelPagerIndicator(
            pageCount: 3,
            currentPage: 2,
            inactiveColor: MeridianColor.bone.opacity(0.3)
        )
        .padding()
        .background(MeridianColor.ink)
    }
    .padding()
    .travelingAppTheme()
}
