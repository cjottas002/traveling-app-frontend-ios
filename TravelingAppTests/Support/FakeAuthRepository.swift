import Foundation
@testable import TravelingApp

/// Guarda los usuarios registrados y responde con el resultado indicado.
final class FakeAuthRepository: AuthRepository {
    private(set) var registered: [String] = []
    private let result: Result<Session, Error>

    init(result: Result<Session, Error> = .success(SessionMother.session())) {
        self.result = result
    }

    func login(username: String, password: String) async throws -> Session {
        try result.get()
    }

    func register(username: String, password: String) async throws {
        _ = try result.get()
        registered.append(username)
    }
}
