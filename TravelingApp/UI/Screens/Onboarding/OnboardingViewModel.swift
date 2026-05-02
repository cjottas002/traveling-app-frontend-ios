import Foundation
import Observation
import SwiftUI

@Observable
final class OnboardingViewModel {
    /// Las tres paginas del onboarding. Cada una usa una foto full-bleed
    /// distinta y el copy editorial en el catalogo `Localizable.xcstrings`.
    let pages: [OnboardingPage] = [
        OnboardingPage(
            imageName: "onboarding1_image",
            locKey: "onboarding1_loc",
            stepLabel: "onboarding1_step",
            titleLeadKey: "onboarding1_title_lead",
            titleEmphasisKey: "onboarding1_title_emphasis",
            bodyKey: "onboarding1_main_text"
        ),
        OnboardingPage(
            imageName: "onboarding2_image",
            locKey: "onboarding2_loc",
            stepLabel: "onboarding2_step",
            titleLeadKey: "onboarding2_title_lead",
            titleEmphasisKey: "onboarding2_title_emphasis",
            bodyKey: "onboarding2_main_text"
        ),
        OnboardingPage(
            imageName: "onboarding3_image",
            locKey: "onboarding3_loc",
            stepLabel: "onboarding3_step",
            titleLeadKey: "onboarding3_title_lead",
            titleEmphasisKey: "onboarding3_title_emphasis",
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
