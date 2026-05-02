import SwiftUI

/// Textura editorial del sistema Meridian: rayas finas en diagonal que
/// "respiran" sobre los hero ink. Replica el CSS:
///
/// ```
/// repeating-linear-gradient(125deg,
///     transparent 0 14px,
///     rgba(244,239,231,0.04) 14px 15px)
/// ```
///
/// Es una capa decorativa pasiva — `allowsHitTesting(false)` para que no
/// intercepte taps. Se compone normalmente sobre `HeroGradient` o sobre el
/// fondo ink del splash. Suele combinarse con `TravelHeroGradient`.
struct TravelStripes: View {
    var color: Color = MeridianColor.bone.opacity(0.04)
    var spacing: CGFloat = 15
    var thickness: CGFloat = 1
    var angle: Angle = .degrees(125)

    var body: some View {
        Canvas { context, size in
            // Rectangulo grande para que, tras rotar, las rayas cubran el
            // area visible aunque el angulo no sea recto.
            let extent = max(size.width, size.height) * 2

            context.translateBy(x: size.width / 2, y: size.height / 2)
            context.rotate(by: angle)
            context.translateBy(x: -extent / 2, y: -extent / 2)

            var x: CGFloat = 0
            while x < extent {
                let rect = CGRect(x: x, y: 0, width: thickness, height: extent)
                context.fill(Path(rect), with: .color(color))
                x += spacing
            }
        }
        .allowsHitTesting(false)
    }
}

#Preview("Meridian Stripes") {
    ZStack {
        MeridianColor.ink.ignoresSafeArea()
        TravelStripes().ignoresSafeArea()
    }
}
