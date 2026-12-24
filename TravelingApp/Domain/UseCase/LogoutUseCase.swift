import Foundation

struct LogoutUseCase {
    let sessionRepository: SessionRepository

    func callAsFunction() {
        sessionRepository.clear()
    }
}
