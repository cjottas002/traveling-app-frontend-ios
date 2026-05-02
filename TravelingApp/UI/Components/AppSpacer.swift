import SwiftUI

/// Fixed-size spacers mirroring the Android `VerticalSpacer` / `HorizontalSpacer`
/// helpers. Prefer these over raw `Spacer().frame(height:)` so spacing is
/// consistent across screens.
struct VerticalSpacer: View {
    let height: CGFloat
    init(_ height: CGFloat) { self.height = height }
    var body: some View {
        Spacer().frame(height: height)
    }
}

struct HorizontalSpacer: View {
    let width: CGFloat
    init(_ width: CGFloat) { self.width = width }
    var body: some View {
        Spacer().frame(width: width)
    }
}
