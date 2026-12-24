import Foundation
import Testing
@testable import TravelingApp

extension NetworkTests {
    @MainActor
    struct DestinationRepositoryImplTests {

        private let repository = DestinationRepositoryImpl(
            client: .stub,
            sessionRepository: FakeSessionRepository(stored: SessionMother.session()),
            pageSize: 2
        )

        @Test func joinsEveryPage() async throws {
            StubURLProtocol.respond(with: [
                (200, page(["1", "2"], total: 3)),
                (200, page(["3"], total: 3)),
            ])

            let destinations = try await repository.list()

            #expect(destinations.map(\.id) == ["1", "2", "3"])
            #expect(StubURLProtocol.requests.map { $0.url?.absoluteString } == [
                "http://localhost:5090/api/Destination/List?pageIndex=1&pageSize=2&orderBy=Name",
                "http://localhost:5090/api/Destination/List?pageIndex=2&pageSize=2&orderBy=Name",
            ])
            #expect(StubURLProtocol.requests.allSatisfy { $0.value(forHTTPHeaderField: "Authorization") == "Bearer jwt" })
        }

        @Test func stopsWhenAPageIsEmptyAlthoughTheTotalIsHigher() async throws {
            StubURLProtocol.respond(with: [(200, page(["1"], total: 5)), (200, page([], total: 5))])

            #expect(try await repository.list().map(\.id) == ["1"])
        }

        @Test(arguments: [
            ("https://img/1.jpg", URL(string: "https://img/1.jpg")),
            ("local:destination_alps", nil),
            ("", nil),
        ])
        func usesOnlyRemoteImages(image: String, expected: URL?) async throws {
            StubURLProtocol.respond(status: 200, body: page(["1"], total: 1, image: image))

            let destination = try #require(try await repository.list().first)

            #expect(destination == Destination(id: "1", name: "Name 1", country: "Suiza", category: "mountain", imageURL: expected))
        }

        @Test func theSessionHasExpiredWhenTheApiRejectsTheToken() async {
            StubURLProtocol.respond(status: 401, body: "")

            await #expect(throws: DestinationError.sessionExpired) { try await repository.list() }
        }

        @Test func needsASession() async {
            StubURLProtocol.respond(status: 200, body: page([], total: 0))
            let repository = DestinationRepositoryImpl(client: .stub, sessionRepository: FakeSessionRepository())

            await #expect(throws: DestinationError.sessionExpired) { try await repository.list() }
            #expect(StubURLProtocol.requests.isEmpty)
        }

        @Test func isUnavailableWhenAPageFails() async {
            StubURLProtocol.respond(with: [(200, page(["1", "2"], total: 3)), (500, "")])

            await #expect(throws: DestinationError.unavailable) { try await repository.list() }
        }

        private func page(_ ids: [String], total: Int, image: String = "https://img") -> String {
            let items = ids.map {
                #"{"id":"\#($0)","name":"Name \#($0)","description":"","country":"Suiza","imageUrl":"\#(image)","category":"mountain"}"#
            }
            return #"{"data":[\#(items.joined(separator: ","))],"count":\#(total),"errors":[],"success":true}"#
        }
    }
}
