import Foundation
import Observation
import SwiftUI

@Observable
final class OnboardingViewModel {
    /// Each page references a localized title/body key that the view then
    /// resolves through `LocalizedStringKey`. Keeping keys here (instead of
    /// raw strings) lets the same view model drive both locales unchanged.
    let pages: [OnboardingPage] = [
        OnboardingPage(
            imageName: "onboarding1_image",
            titleKey: "onboarding1_title",
            bodyKey: "onboarding1_main_text"
        ),
        OnboardingPage(
            imageName: "onboarding2_image",
            titleKey: "onboarding2_title",
            bodyKey: "onboarding2_main_text"
        ),
        OnboardingPage(
            imageName: "onboarding3_image",
            titleKey: "onboarding3_title",
            bodyKey: "onboarding3_main_text"
        )
    ]

    var currentPage: Int = 0

    var isFirstPage: Bool { currentPage == 0 }
    var isLastPage: Bool { currentPage == pages.count - 1 }

    func next() {
        guard currentPage < pages.count - 1 else { return }
        currentPage += 1
    }
}
