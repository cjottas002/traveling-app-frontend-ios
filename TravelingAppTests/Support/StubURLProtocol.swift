import Foundation

/// Responde a las peticiones sin salir a la red.
final class StubURLProtocol: URLProtocol, @unchecked Sendable {
    nonisolated(unsafe) private static var responses: [(status: Int, body: String)] = []
    nonisolated(unsafe) private(set) static var requests: [URLRequest] = []
    nonisolated(unsafe) private(set) static var lastBody = Data()

    static var lastRequest: URLRequest? { requests.last }

    /// Una respuesta por peticion, en orden. Sin respuestas, no hay conexion.
    static func respond(with responses: [(status: Int, body: String)]) {
        self.responses = responses
        requests = []
    }

    static func respond(status: Int, body: String) { respond(with: [(status, body)]) }
    static func fail() { respond(with: []) }

    override class func canInit(with request: URLRequest) -> Bool { true }
    override class func canonicalRequest(for request: URLRequest) -> URLRequest { request }

    override func startLoading() {
        Self.requests.append(request)
        Self.lastBody = request.httpBodyStream.map(Self.read) ?? Data()

        guard !Self.responses.isEmpty, let url = request.url,
              case let (status, body) = Self.responses.removeFirst(),
              let response = HTTPURLResponse(url: url, statusCode: status, httpVersion: nil, headerFields: nil) else {
            client?.urlProtocol(self, didFailWithError: URLError(.notConnectedToInternet))
            return
        }
        client?.urlProtocol(self, didReceive: response, cacheStoragePolicy: .notAllowed)
        client?.urlProtocol(self, didLoad: Data(body.utf8))
        client?.urlProtocolDidFinishLoading(self)
    }

    override func stopLoading() {}

    private static func read(_ stream: InputStream) -> Data {
        stream.open()
        defer { stream.close() }
        var data = Data()
        var buffer = [UInt8](repeating: 0, count: 1024)
        while case let count = stream.read(&buffer, maxLength: buffer.count), count > 0 {
            data.append(buffer, count: count)
        }
        return data
    }
}
