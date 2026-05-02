import SwiftUI

/// Splash editorial Meridian: fondo ink, halo radial ember en el centro,
/// textura sutil de rayas diagonales y la marca verticalmente al medio.
/// Sin spinners, sin loaders. Espera 2 s y entrega el control al router.
struct SplashScreen: View {
    @Environment(\.appColors) private var colors

    let onFinished: () -> Void

    var body: some View {
        ZStack {
            colors.ink
                .ignoresSafeArea()

            // Halo radial ember al 15% — la "luz" del splash.
            EllipticalGradient(
                colors: [colors.ember.opacity(0.15), .clear],
                center: .center,
                startRadiusFraction: 0,
                endRadiusFraction: 0.7
            )
            .ignoresSafeArea()

            TravelStripes()
                .ignoresSafeArea()

            TravelBrandMark(tagKey: "splash_tag")
        }
        .task {
            try? await Task.sleep(for: .seconds(2))
            onFinished()
        }
    }
}

#Preview("Splash") {
    SplashScreen(onFinished: {})
        .travelingAppTheme()
}
