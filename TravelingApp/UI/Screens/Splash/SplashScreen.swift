import SwiftUI

/// Cold-start splash. Matches Android `SplashScreen`: fills the screen with
/// `splash_image`, waits 2 seconds, and hands control back to the root view.
struct SplashScreen: View {
    @Environment(\.appColors) private var colors

    let onFinished: () -> Void

    var body: some View {
        ZStack {
            colors.background
                .ignoresSafeArea()

            Image("splash_image")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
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
