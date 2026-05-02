import SwiftUI

/// Spacers de tamaño fijo. Cuando el layout pide un hueco concreto entre
/// dos elementos, usar `TravelVerticalSpacer(AppSpacing.md)` en vez de
/// `Spacer().frame(height: 16)` para que la dimension salga del catalogo
/// `AppSpacing` y no de un literal.
struct TravelVerticalSpacer: View {
    let height: CGFloat
    init(_ height: CGFloat) { self.height = height }
    var body: some View {
        Spacer().frame(height: height)
    }
}

struct TravelHorizontalSpacer: View {
    let width: CGFloat
    init(_ width: CGFloat) { self.width = width }
    var body: some View {
        Spacer().frame(width: width)
    }
}
