import Foundation
import Testing
@testable import TravelingApp

@MainActor
@Suite(.serialized)
struct AuthRepositoryImplTests {

    private let repository: AuthRepositoryImpl

    init() {
        let configuration = URLSessionConfiguration.ephemeral
        configuration.protocolClasses = [StubURLProtocol.self]
        let client = APIClient(baseURL: URL(string: "http://localhost:5090")!, urlSession: URLSession(configuration: configuration))
        repository = AuthRepositoryImpl(client: client)
    }

    @Test func sendsTheCredentialsAndReturnsTheSession() async throws {
        // El segundo tramo del token es {"exp":1000}.
        StubURLProtocol.respond(status: 200, body: #"{"data":{"userId":"1","token":"a.eyJleHAiOjEwMDB9.b","role":"Admin"},"count":1,"errors":[],"success":true}"#)

        let session = try await repository.login(username: "admin", password: "secret")

        #expect(session == Session(token: "a.eyJleHAiOjEwMDB9.b", username: "admin", role: "Admin", expiresAt: Date(timeIntervalSince1970: 1_000)))
        let request = try #require(StubURLProtocol.lastRequest)
        #expect(request.httpMethod == "POST")
        #expect(request.url?.absoluteString == "http://localhost:5090/api/Account/Login")
        #expect(request.value(forHTTPHeaderField: "Content-Type") == "application/json")
        let body = try JSONDecoder().decode([String: String].self, from: StubURLProtocol.lastBody)
        #expect(body == ["username": "admin", "password": "secret"])
    }

    @Test func explainsWhyTheApiRejectsTheCredentials() async {
        StubURLProtocol.respond(status: 401, body: #"{"data":null,"count":0,"errors":[{"memberNames":["Username"],"errorMessage":"Usuario o contraseña incorrectos"}],"success":false}"#)

        await #expect(throws: AuthError.rejected("Usuario o contraseña incorrectos")) {
            try await repository.login(username: "admin", password: "x")
        }
    }

    @Test(arguments: [
        "<html>Bad gateway</html>",
        #"{"data":{"token":"not-a-jwt","role":null},"errors":[]}"#,
        #"{"data":null,"errors":null}"#,
    ])
    func isUnavailableWhenTheAnswerIsNotTheExpectedOne(body: String) async {
        StubURLProtocol.respond(status: 502, body: body)

        await #expect(throws: AuthError.unavailable) { try await repository.login(username: "admin", password: "secret") }
    }

    @Test func registersTheUser() async throws {
        StubURLProtocol.respond(status: 200, body: #"{"data":{"isRegistered":true},"count":1,"errors":[],"success":true}"#)

        try await repository.register(username: "new", password: "Secret123")

        #expect(StubURLProtocol.lastRequest?.url?.absoluteString == "http://localhost:5090/api/Account/Register")
        let body = try JSONDecoder().decode([String: String].self, from: StubURLProtocol.lastBody)
        #expect(body == ["username": "new", "password": "Secret123"])
    }

    @Test func explainsEveryReasonToRejectTheRegistration() async {
        StubURLProtocol.respond(status: 400, body: #"{"data":null,"errors":[{"errorMessage":"Uno"},{"errorMessage":"Dos"}]}"#)

        await #expect(throws: AuthError.rejected("Uno\nDos")) {
            try await repository.register(username: "new", password: "x")
        }
    }

    @Test func doesNotTrustARegistrationTheApiDoesNotConfirm() async {
        StubURLProtocol.respond(status: 200, body: #"{"data":{"isRegistered":false},"errors":[]}"#)

        await #expect(throws: AuthError.unavailable) { try await repository.register(username: "new", password: "Secret123") }
    }

    @Test func isUnavailableWithoutConnection() async {
        StubURLProtocol.fail()

        await #expect(throws: AuthError.unavailable) { try await repository.login(username: "admin", password: "secret") }
    }
}
