import SwiftUI

/// Fondo de hero del sistema Meridian: capa base `ink`, encima un degradado
/// elíptico con un color "caliente" (ink-3, moss o ember-2) descentrado, y
/// arriba del todo un degradado lineal vertical que oscurece la zona baja
/// para que el contenido editorial siempre se lea sobre fondo sólido.
///
/// La composición replica el CSS del onboarding Meridian:
///
/// ```
/// linear-gradient(180deg, ink 0%, ink @ .95 85%)
/// + radial-gradient(ellipse, hot 0%, ink 70%)
/// + ink (base)
/// ```
///
/// Tres variantes — `.ink` (default, "Reserva con sentido"), `.green`
/// ("Discover", radial moss arriba-izquierda) y `.red` ("Begin", radial
/// ember-2 abajo-derecha).
struct TravelHeroGradient: View {
    enum Variant {
        case ink
        case green
        case red
    }

    @Environment(\.appColors) private var colors
    let variant: Variant

    var body: some View {
        ZStack {
            colors.ink

            EllipticalGradient(
                colors: [hotColor, colors.ink],
                center: hotCenter,
                startRadiusFraction: 0,
                endRadiusFraction: 0.7
            )

            LinearGradient(
                colors: [
                    colors.ink.opacity(0),
                    colors.ink.opacity(0.95)
                ],
                startPoint: .top,
                endPoint: UnitPoint(x: 0.5, y: 0.85)
            )
        }
    }

    private var hotColor: Color {
        switch variant {
        case .ink:   return colors.ink3
        case .green: return colors.moss
        case .red:   return colors.ember2
        }
    }

    private var hotCenter: UnitPoint {
        switch variant {
        case .ink:   return UnitPoint(x: 0.5, y: 0.30)
        case .green: return UnitPoint(x: 0.30, y: 0.30)
        case .red:   return UnitPoint(x: 0.80, y: 0.70)
        }
    }
}

#Preview("Hero Gradient") {
    VStack(spacing: AppSpacing.md) {
        TravelHeroGradient(variant: .green).frame(height: 200)
        TravelHeroGradient(variant: .ink).frame(height: 200)
        TravelHeroGradient(variant: .red).frame(height: 200)
    }
    .padding()
    .travelingAppTheme()
}
