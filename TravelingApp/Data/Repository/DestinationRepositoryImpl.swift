import Foundation

struct DestinationRepositoryImpl: DestinationRepository {
    let client: APIClient
    let sessionRepository: SessionRepository
    var pageSize = 50

    func list() async throws -> [Destination] {
        guard let token = sessionRepository.load()?.token else { throw DestinationError.sessionExpired }

        do {
            return try await fetchAllPages(token: token).map { $0.toDestination() }
        } catch is APIClient.Unauthorized {
            throw DestinationError.sessionExpired
        } catch let error where error is CancellationError || (error as? URLError)?.code == .cancelled {
            throw CancellationError()
        } catch {
            throw DestinationError.unavailable
        }
    }

    private func fetchAllPages(token: String) async throws -> [DestinationDTO] {
        var destinations: [DestinationDTO] = []
        var pageIndex = 1
        while true {
            let page = try await fetchPage(pageIndex, token: token)
            guard let items = page.data else { throw DestinationError.unavailable }

            destinations += items
            if items.isEmpty || destinations.count >= page.count ?? 0 { return destinations }
            pageIndex += 1
        }
    }

    private func fetchPage(_ pageIndex: Int, token: String) async throws -> APIResponseDTO<[DestinationDTO]> {
        let query = [
            URLQueryItem(name: "pageIndex", value: String(pageIndex)),
            URLQueryItem(name: "pageSize", value: String(pageSize)),
            URLQueryItem(name: "orderBy", value: "Name")
        ]
        return try await client.get("api/Destination/List", query: query, token: token)
    }
}
