import Foundation
import Testing
@testable import TravelingApp

@MainActor
struct SessionRepositoryImplTests {

    @Test func keepsOnlyTheLastSessionUntilItIsCleared() throws {
        let repository = SessionRepositoryImpl(service: "SessionRepositoryImplTests")
        defer { repository.clear() }
        repository.clear()
        #expect(repository.load() == nil)

        try repository.save(SessionMother.session())
        let last = Session(token: "new", username: "customer1", role: nil, expiresAt: Date(timeIntervalSince1970: 10))
        try repository.save(last)
        #expect(repository.load() == last)

        repository.clear()
        #expect(repository.load() == nil)
    }
}
