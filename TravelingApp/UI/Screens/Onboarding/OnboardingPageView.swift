import SwiftUI

/// Slide individual del onboarding Meridian. Replica el HTML de la spec:
///
/// ```
/// ┌──────────────────────────────────────┐
/// │ — SAHARA · ERG CHEBBI                │  loc top-left, mono
/// │                                      │
/// │     [hero radial + stripes]          │
/// │                                      │
/// │                                      │
/// │ 01 / 03 · DISCOVER                   │  step mono ember
/// │ Descubre lo que                      │  display Bricolage 38pt
/// │ aún no buscas.                       │  italic ember (emphasis)
/// │                                      │
/// │ Una curaduria de viajes pequeños...  │  body lead bone-70
/// │                                      │
/// │ [Saltar]   [Continuar              ] │  acts (o solo [Iniciar sesion] full)
/// │           · · ·                      │  pager dots
/// └──────────────────────────────────────┘
/// ```
///
/// El padre (`OnboardingScreen`) lleva el estado del pager y pasa los
/// closures de accion. El layout vive en un VStack alineado al fondo: la
/// imagen no es una foto sino un `TravelHeroGradient` con la variante que
/// trae la pagina (`green / ink / red`).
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
            TravelHeroGradient(variant: page.variant)
                .ignoresSafeArea()

            TravelStripes()
                .ignoresSafeArea()

            // Loc top-left con prefijo em-dash en ember.
            locLabel
                .padding(.leading, AppLayout.onboardingHorizontal)
                .padding(.top, AppDimens.statusBar + AppSpacing.sm)

            // Bloque editorial al fondo.
            VStack(alignment: .leading, spacing: 0) {
                Spacer(minLength: 0)

                Text(verbatim: stepLabel)
                    .font(AppTypography.monoEyebrow)
                    .tracking(AppTracking.monoXl)
                    .textCase(.uppercase)
                    .foregroundStyle(colors.ember)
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
                    .frame(maxWidth: 280, alignment: .leading)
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

    private var locLabel: some View {
        HStack(spacing: 0) {
            Text(verbatim: "—  ")
                .font(AppTypography.monoEyebrowSm)
                .foregroundStyle(colors.ember)
            Text(page.locKey)
                .font(AppTypography.monoEyebrowSm)
                .tracking(AppTracking.monoXl)
                .textCase(.uppercase)
                .foregroundStyle(colors.bone.opacity(0.55))
        }
    }

    /// "01 / 03 · {STEP}" — el numero de pagina viene del index, el nombre
    /// del paso del catalogo de strings.
    private var stepLabel: String {
        let total = String(format: "%02d", pageCount)
        let current = String(format: "%02d", currentIndex + 1)
        let step = String(localized: page.stepLabel)
        return "\(current) / \(total) · \(step)"
    }

    @ViewBuilder
    private var buttons: some View {
        if isLastPage {
            TravelPrimaryButton(titleKey: "login", variant: .ember, action: onLogin)
        } else {
            HStack(spacing: AppSpacing.sm + AppSpacing.xxs) {
                Button(action: onSkip) {
                    Text("skip")
                        .font(AppTypography.chromeButton.weight(.regular))
                        .foregroundStyle(colors.bone.opacity(0.6))
                        .padding(.horizontal, AppLayout.screenHorizontal)
                        .frame(height: AppDimens.buttonHeight)
                }
                .buttonStyle(.plain)

                TravelPrimaryButton(titleKey: "next", variant: .ember, action: onNext)
            }
        }
    }
}

#Preview("Onboarding Page · Discover") {
    OnboardingPageView(
        page: OnboardingPage(
            variant: .green,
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
            variant: .ink,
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
            variant: .red,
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
