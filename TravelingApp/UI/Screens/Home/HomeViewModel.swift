import Foundation
import Observation

@Observable
final class HomeViewModel {
    let username: String
    private(set) var destinations: [Destination] = []
    private(set) var isLoading = false
    private(set) var hasFailed = false
    var isSessionExpired = false
    private var hasLoaded = false

    /// La API ha respondido que no hay destinos.
    var isEmpty: Bool {
        hasLoaded && destinations.isEmpty
    }

    private let listDestinations: ListDestinationsUseCase
    private let logoutUseCase: LogoutUseCase

    init(restoreSession: RestoreSessionUseCase, listDestinations: ListDestinationsUseCase, logout: LogoutUseCase) {
        username = restoreSession()?.username ?? ""
        self.listDestinations = listDestinations
        logoutUseCase = logout
    }

    /// Si falla, conserva los destinos que ya se ven.
    func load() async {
        guard !isLoading else { return }

        isLoading = true
        defer { isLoading = false }

        do {
            destinations = try await listDestinations()
            hasFailed = false
            hasLoaded = true
        } catch is CancellationError {
            return
        } catch DestinationError.sessionExpired {
            isSessionExpired = true
        } catch {
            hasFailed = true
        }
    }

    func logout() {
        logoutUseCase()
    }
}
