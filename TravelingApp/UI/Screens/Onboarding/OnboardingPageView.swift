import SwiftUI

/// Slide individual del onboarding Meridian. El padre (`OnboardingScreen`)
/// es quien lleva el estado del pager y pasa los closures de accion. Layout:
/// `GeometryReader` da el ancho exacto y el bloque de contenido recibe un
/// ancho **fijo** de `width - 2 * screenHorizontal` para que ningun hijo
/// pueda escaparse del contenedor.
///
/// El boton final es **ember** (CTA del onboarding en Meridian); el boton
/// "Siguiente" intermedio tambien es ember. El "Saltar" es secundario sobre
/// fondo translucido.
struct OnboardingPageView: View {
    @Environment(\.appColors) private var colors

    let page: OnboardingPage
    let isFirstPage: Bool
    let isLastPage: Bool
    let currentIndex: Int
    let pageCount: Int
    let onNext: () -> Void
    let onSkip: () -> Void
    let onLogin: () -> Void

    var body: some View {
        GeometryReader { proxy in
            let contentWidth = proxy.size.width - AppLayout.onboardingHorizontal * 2

            ZStack(alignment: .bottom) {
                Image(page.imageName)
                    .resizable()
                    .scaledToFill()
                    .frame(width: proxy.size.width, height: proxy.size.height)
                    .clipped()

                LinearGradient(
                    colors: [
                        colors.ink.opacity(0.0),
                        colors.ink.opacity(0.55),
                        colors.ink.opacity(0.95)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )

                VStack(alignment: .leading, spacing: AppSpacing.sm) {
                    Text(page.titleKey)
                        .font(AppTypography.displayAuth)
                        .tracking(AppTracking.displayTight)
                        .foregroundStyle(colors.bone)

                    Text(page.bodyKey)
                        .font(AppTypography.bodyLead)
                        .foregroundStyle(colors.bone.opacity(0.7))

                    Spacer().frame(height: AppSpacing.lg)

                    buttons

                    Spacer().frame(height: AppSpacing.md)

                    PagerIndicator(
                        pageCount: pageCount,
                        currentPage: currentIndex,
                        inactiveColor: colors.bone.opacity(0.3)
                    )
                    .frame(width: contentWidth, alignment: .center)
                }
                .frame(width: contentWidth, alignment: .leading)
                .padding(.bottom, AppLayout.screenBottom + AppSpacing.sm)
            }
            .frame(width: proxy.size.width, height: proxy.size.height)
        }
        .ignoresSafeArea()
    }

    @ViewBuilder
    private var buttons: some View {
        if isLastPage {
            PrimaryButton(titleKey: "login", variant: .ember, action: onLogin)
        } else if isFirstPage {
            PrimaryButton(titleKey: "next", variant: .ember, action: onNext)
        } else {
            HStack(spacing: AppSpacing.sm) {
                SecondaryButton(titleKey: "skip", action: onSkip)
                PrimaryButton(titleKey: "next", variant: .ember, action: onNext)
            }
        }
    }
}

#Preview("Onboarding Page - First") {
    OnboardingPageView(
        page: OnboardingPage(
            imageName: "onboarding1_image",
            titleKey: "onboarding1_title",
            bodyKey: "onboarding1_main_text"
        ),
        isFirstPage: true,
        isLastPage: false,
        currentIndex: 0,
        pageCount: 3,
        onNext: {},
        onSkip: {},
        onLogin: {}
    )
    .travelingAppTheme()
}

#Preview("Onboarding Page - Middle") {
    OnboardingPageView(
        page: OnboardingPage(
            imageName: "onboarding2_image",
            titleKey: "onboarding2_title",
            bodyKey: "onboarding2_main_text"
        ),
        isFirstPage: false,
        isLastPage: false,
        currentIndex: 1,
        pageCount: 3,
        onNext: {},
        onSkip: {},
        onLogin: {}
    )
    .travelingAppTheme()
}

#Preview("Onboarding Page - Last") {
    OnboardingPageView(
        page: OnboardingPage(
            imageName: "onboarding3_image",
            titleKey: "onboarding3_title",
            bodyKey: "onboarding3_main_text"
        ),
        isFirstPage: false,
        isLastPage: true,
        currentIndex: 2,
        pageCount: 3,
        onNext: {},
        onSkip: {},
        onLogin: {}
    )
    .travelingAppTheme()
}
