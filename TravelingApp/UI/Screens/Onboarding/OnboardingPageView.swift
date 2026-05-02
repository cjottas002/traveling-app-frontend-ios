import SwiftUI

/// Slide individual del onboarding. Mismo layout que el cliente Android:
/// foto full-bleed + scrim vertical + bloque editorial en la parte inferior.
///
/// ```
/// ┌──────────────────────────────────────┐
/// │ —— Sahara · Erg Chebbi               │  rule ember + loc bone-mute
/// │                                      │
/// │     [foto del destino]               │
/// │                                      │
/// │ —— 01 / 03 · DISCOVER                │  rule ember + step ember
/// │ Descubre lo que                      │  display Bricolage 38pt
/// │ aún no buscas.                       │  italic ember (emphasis)
/// │                                      │
/// │ Una curaduria de viajes pequeños...  │  body lead bone-70
/// │                                      │
/// │ [   Empezar   ]                      │  primer slide: 1 CTA ember
/// │           · · ·                      │  pager dots
/// └──────────────────────────────────────┘
/// ```
///
/// El padre (`OnboardingScreen`) lleva el estado del pager y pasa los
/// closures de accion. El primer slide muestra "Empezar" full-width; los
/// intermedios `[Saltar] [Continuar]` en 50/50; el ultimo "Iniciar sesion"
/// full-width — copiando el comportamiento del Android.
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
        ZStack(alignment: .topLeading) {
            Image(page.imageName)
                .resizable()
                .scaledToFill()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .clipped()
                .ignoresSafeArea()

            scrim
                .ignoresSafeArea()

            // Loc top-left: rule ember + texto bone-mute en mayusculas.
            HStack(spacing: AppSpacing.sm) {
                Rectangle()
                    .fill(colors.ember)
                    .frame(width: 16, height: 1)
                Text(page.locKey)
                    .font(AppTypography.monoEyebrowSm)
                    .tracking(AppTracking.monoLg)
                    .textCase(.uppercase)
                    .foregroundStyle(colors.bone.opacity(0.55))
            }
            .padding(.leading, AppLayout.onboardingHorizontal)
            .padding(.top, AppDimens.statusBar + AppSpacing.sm)

            // Bloque editorial al fondo.
            VStack(alignment: .leading, spacing: 0) {
                Spacer(minLength: 0)

                stepIndicator
                    .padding(.bottom, AppSpacing.sm + AppSpacing.xs)

                TravelEditorialTitle(
                    leadKey: page.titleLeadKey,
                    emphasisKey: page.titleEmphasisKey,
                    leadColor: colors.bone
                )
                .padding(.bottom, AppSpacing.sm + AppSpacing.xxs)

                Text(page.bodyKey)
                    .font(AppTypography.bodyLead)
                    .foregroundStyle(colors.bone.opacity(0.7))
                    .frame(maxWidth: 320, alignment: .leading)
                    .padding(.bottom, AppSpacing.lg)

                buttons

                TravelPagerIndicator(
                    pageCount: pageCount,
                    currentPage: currentIndex,
                    inactiveColor: colors.bone.opacity(0.3)
                )
                .frame(maxWidth: .infinity, alignment: .center)
                .padding(.top, AppSpacing.lg - AppSpacing.xxs)
            }
            .padding(.horizontal, AppLayout.onboardingHorizontal)
            .padding(.bottom, AppLayout.screenBottom + AppSpacing.xl)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomLeading)
        }
    }

    /// Scrim vertical que garantiza que el texto se lea sobre cualquier
    /// foto. Replica el `TravelGradients.heroOverlay` del Android: arriba
    /// transparente, 60% en ink al 40% de alpha, abajo ink al 95%.
    private var scrim: some View {
        LinearGradient(
            stops: [
                Gradient.Stop(color: colors.ink.opacity(0),    location: 0.0),
                Gradient.Stop(color: colors.ink.opacity(0.40), location: 0.6),
                Gradient.Stop(color: colors.ink.opacity(0.95), location: 1.0)
            ],
            startPoint: .top,
            endPoint: .bottom
        )
    }

    /// "—— 01 / 03 · DISCOVER" — el numero viene del index, el nombre del
    /// paso del catalogo de strings.
    private var stepIndicator: some View {
        HStack(spacing: AppSpacing.sm) {
            Rectangle()
                .fill(colors.ember)
                .frame(width: 16, height: 1)
            Text(verbatim: stepLabel)
                .font(AppTypography.monoEyebrow)
                .tracking(AppTracking.monoXl)
                .textCase(.uppercase)
                .foregroundStyle(colors.ember)
        }
    }

    private var stepLabel: String {
        let total = String(format: "%02d", pageCount)
        let current = String(format: "%02d", currentIndex + 1)
        let step = String(localized: page.stepLabel)
        return "\(current) / \(total) · \(step)"
    }

    @ViewBuilder
    private var buttons: some View {
        if isFirstPage {
            TravelPrimaryButton(titleKey: "onboarding_get_started", variant: .ember, action: onNext)
        } else if isLastPage {
            TravelPrimaryButton(titleKey: "login", variant: .ember, action: onLogin)
        } else {
            HStack(spacing: AppSpacing.sm + AppSpacing.xxs) {
                TravelSecondaryButton(titleKey: "skip", action: onSkip)
                    .frame(maxWidth: .infinity)
                TravelPrimaryButton(titleKey: "next", variant: .ember, action: onNext)
                    .frame(maxWidth: .infinity)
            }
        }
    }
}

#Preview("Onboarding Page · Discover") {
    OnboardingPageView(
        page: OnboardingPage(
            imageName: "onboarding1_image",
            locKey: "onboarding1_loc",
            stepLabel: "onboarding1_step",
            titleLeadKey: "onboarding1_title_lead",
            titleEmphasisKey: "onboarding1_title_emphasis",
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

#Preview("Onboarding Page · Reserve") {
    OnboardingPageView(
        page: OnboardingPage(
            imageName: "onboarding2_image",
            locKey: "onboarding2_loc",
            stepLabel: "onboarding2_step",
            titleLeadKey: "onboarding2_title_lead",
            titleEmphasisKey: "onboarding2_title_emphasis",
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

#Preview("Onboarding Page · Begin") {
    OnboardingPageView(
        page: OnboardingPage(
            imageName: "onboarding3_image",
            locKey: "onboarding3_loc",
            stepLabel: "onboarding3_step",
            titleLeadKey: "onboarding3_title_lead",
            titleEmphasisKey: "onboarding3_title_emphasis",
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
