import Foundation
@testable import TravelingApp

struct FakeAuthRepository: AuthRepository {
    let result: Result<Session, Error>

    func login(username: String, password: String) async throws -> Session {
        try result.get()
    }
}
