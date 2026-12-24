import Foundation
@testable import TravelingApp

/// Devuelve un resultado por llamada, en orden, y repite el ultimo.
final class FakeDestinationRepository: DestinationRepository {
    private var results: [Result<[Destination], Error>]

    init(_ results: Result<[Destination], Error>...) {
        self.results = results
    }

    func list() async throws -> [Destination] {
        try (results.count > 1 ? results.removeFirst() : results[0]).get()
    }
}
