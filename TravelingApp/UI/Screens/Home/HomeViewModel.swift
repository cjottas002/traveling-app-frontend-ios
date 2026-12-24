import Foundation
import Observation

@Observable
final class HomeViewModel {
    let username: String

    private let logoutUseCase: LogoutUseCase

    init(restoreSession: RestoreSessionUseCase, logout: LogoutUseCase) {
        username = restoreSession()?.username ?? ""
        logoutUseCase = logout
    }

    func logout() {
        logoutUseCase()
    }
}
