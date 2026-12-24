import Foundation

struct APIClient {
    let baseURL: URL
    var urlSession: URLSession = .shared

    /// Devuelve el cuerpo tambien cuando el estado HTTP es un error: la API
    /// explica el motivo en el mismo formato.
    func post<Body: Encodable, Response: Decodable>(_ path: String, body: Body) async throws -> Response {
        var request = URLRequest(url: baseURL.appending(path: path), timeoutInterval: 10)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try JSONEncoder().encode(body)

        let (data, _) = try await urlSession.data(for: request)
        return try JSONDecoder().decode(Response.self, from: data)
    }
}
