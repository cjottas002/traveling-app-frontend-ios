import Testing
@testable import TravelingApp

@MainActor
struct OnboardingViewModelTests {

    private let viewModel = OnboardingViewModel()

    @Test func startsOnTheFirstPage() {
        #expect(viewModel.isFirstPage)
        #expect(!viewModel.isLastPage)
    }

    @Test func nextStopsOnTheLastPage() {
        for _ in 0...viewModel.pages.count { viewModel.next() }

        #expect(viewModel.currentPage == viewModel.pages.count - 1)
        #expect(viewModel.isLastPage)
        #expect(!viewModel.isFirstPage)
    }
}
