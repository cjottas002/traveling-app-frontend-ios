import Foundation
import Testing
@testable import TravelingApp

/// Agrupa las suites que usan `StubURLProtocol`: comparten sus respuestas, asi
/// que no pueden ejecutarse a la vez.
@Suite(.serialized)
enum NetworkTests {}

extension APIClient {
    static var stub: APIClient {
        let configuration = URLSessionConfiguration.ephemeral
        configuration.protocolClasses = [StubURLProtocol.self]
        return APIClient(baseURL: URL(string: "http://localhost:5090")!, urlSession: URLSession(configuration: configuration))
    }
}
