import Foundation

struct APIClient {
    /// La API no acepta el token. Responde sin cuerpo.
    struct Unauthorized: Error {}

    let baseURL: URL
    var urlSession: URLSession = .shared

    /// Devuelve el cuerpo tambien cuando el estado HTTP es un error: la API
    /// explica el motivo en el mismo formato.
    func post<Body: Encodable, Response: Decodable>(_ path: String, body: Body) async throws -> Response {
        var request = request(for: baseURL.appending(path: path))
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try JSONEncoder().encode(body)

        let (data, _) = try await urlSession.data(for: request)
        return try JSONDecoder().decode(Response.self, from: data)
    }

    func get<Response: Decodable>(_ path: String, query: [URLQueryItem], token: String) async throws -> Response {
        var request = request(for: baseURL.appending(path: path).appending(queryItems: query))
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")

        let (data, response) = try await urlSession.data(for: request)
        if (response as? HTTPURLResponse)?.statusCode == 401 { throw Unauthorized() }
        return try JSONDecoder().decode(Response.self, from: data)
    }

    private func request(for url: URL) -> URLRequest {
        URLRequest(url: url, timeoutInterval: 10)
    }
}
