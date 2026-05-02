import Foundation
import Observation
import SwiftUI

@Observable
final class OnboardingViewModel {
    /// Las tres paginas del onboarding Meridian. Cada una usa una variante
    /// de hero distinta (verde/ink/rojo) y todas las cadenas vienen del
    /// catalogo `Localizable.xcstrings` para respetar el idioma del SO.
    let pages: [OnboardingPage] = [
        OnboardingPage(
            variant: .green,
            locKey: "onboarding1_loc",
            stepLabel: "onboarding1_step",
            titleLeadKey: "onboarding1_title_lead",
            titleEmphasisKey: "onboarding1_title_emphasis",
            bodyKey: "onboarding1_main_text"
        ),
        OnboardingPage(
            variant: .ink,
            locKey: "onboarding2_loc",
            stepLabel: "onboarding2_step",
            titleLeadKey: "onboarding2_title_lead",
            titleEmphasisKey: "onboarding2_title_emphasis",
            bodyKey: "onboarding2_main_text"
        ),
        OnboardingPage(
            variant: .red,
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
