import SwiftUI

/// Single onboarding slide. The parent owns the pager state and passes the
/// action closures down. Mirrors `OnBoardingPage` in Android's onboarding
/// feature, including the skip-goes-straight-to-login behaviour.
///
/// Layout: `GeometryReader` gives the exact screen width, the content block
/// is given a **fixed** width of `width - 2 * screenPadding`. No `maxWidth`
/// or padding tricks that could let children escape their container.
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
            let contentWidth = proxy.size.width - AppDimens.screenPadding * 2

            ZStack(alignment: .bottom) {
                Image(page.imageName)
                    .resizable()
                    .scaledToFill()
                    .frame(width: proxy.size.width, height: proxy.size.height)
                    .clipped()

                LinearGradient(
                    colors: [
                        Color.black.opacity(0.1),
                        Color.black.opacity(0.4),
                        Color.black.opacity(0.85)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )

                VStack(alignment: .leading, spacing: AppSpacing.sm) {
                    Text(page.titleKey)
                        .font(AppTypography.headlineMedium)
                        .foregroundStyle(.white)

                    Text(page.bodyKey)
                        .font(AppTypography.bodyMedium)
                        .foregroundStyle(.white.opacity(0.9))

                    Spacer().frame(height: AppSpacing.lg)

                    buttons

                    Spacer().frame(height: AppSpacing.md)

                    PagerIndicator(
                        pageCount: pageCount,
                        currentPage: currentIndex,
                        activeColor: .white,
                        inactiveColor: .white.opacity(0.4)
                    )
                    .frame(width: contentWidth, alignment: .center)
                }
                .frame(width: contentWidth, alignment: .leading)
                .padding(.bottom, AppDimens.screenBottomPadding)
            }
            .frame(width: proxy.size.width, height: proxy.size.height)
        }
        .ignoresSafeArea()
    }

    @ViewBuilder
    private var buttons: some View {
        if isLastPage {
            PrimaryButton(titleKey: "login", action: onLogin)
        } else if isFirstPage {
            PrimaryButton(titleKey: "next", action: onNext)
        } else {
            HStack(spacing: AppSpacing.sm) {
                SecondaryButton(titleKey: "skip", action: onSkip)
                PrimaryButton(titleKey: "next", action: onNext)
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
