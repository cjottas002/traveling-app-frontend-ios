import SwiftUI

/// Marco comun del login y el registro: foto a pantalla completa y formulario
/// centrado. El teclado reduce el espacio: el formulario se centra en lo que
/// queda y, si no cabe, se puede desplazar.
struct AuthLayoutView<Content: View>: View {
    @Environment(\.appColors) private var colors

    let titleKey: LocalizedStringKey
    @ViewBuilder let content: Content

    var body: some View {
        GeometryReader { proxy in
            ScrollView {
                VStack(alignment: .leading, spacing: AppLayout.cardSpacing) {
                    Text(titleKey)
                        .font(AppTypography.displayAuth)
                        .tracking(AppTracking.displayTight)
                        .foregroundStyle(colors.bone)
                    content
                }
                .padding(.horizontal, AppLayout.screenHorizontal)
                .frame(maxWidth: .infinity, minHeight: proxy.size.height)
            }
            .scrollBounceBehavior(.basedOnSize)
        }
        .background { background }
    }

    private var background: some View {
        GeometryReader { proxy in
            ZStack {
                Image("login_nomads_city_tour")
                    .resizable()
                    .scaledToFill()
                    .frame(width: proxy.size.width, height: proxy.size.height)
                    .clipped()

                LinearGradient(
                    colors: [
                        colors.ink.opacity(0.2),
                        colors.ink.opacity(0.55),
                        colors.ink.opacity(0.95)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
            }
        }
        .ignoresSafeArea()
    }
}
