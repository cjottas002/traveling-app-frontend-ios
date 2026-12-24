import Foundation
import Network

/// API minima en este mismo equipo, para no depender del backend real.
/// Acepta cualquier usuario con la contraseña `secret`.
final class StubBackend: @unchecked Sendable {
    private let listener: NWListener
    private let queue = DispatchQueue(label: "StubBackend")

    var url: String { "http://localhost:\(listener.port?.rawValue ?? 0)" }

    init() throws {
        listener = try NWListener(using: .tcp)
        let ready = DispatchSemaphore(value: 0)
        listener.stateUpdateHandler = { if case .ready = $0 { ready.signal() } }
        listener.newConnectionHandler = { [queue] connection in
            connection.start(queue: queue)
            Self.receive(on: connection, previous: Data())
        }
        listener.start(queue: queue)
        _ = ready.wait(timeout: .now() + 5)
    }

    func stop() {
        listener.cancel()
    }

    private static func receive(on connection: NWConnection, previous: Data) {
        connection.receive(minimumIncompleteLength: 1, maximumLength: 65_536) { data, _, isComplete, error in
            let received = previous + (data ?? Data())
            // El cuerpo puede llegar despues de las cabeceras: termina con la llave del JSON.
            if received.last == UInt8(ascii: "}") {
                answer(String(decoding: received, as: UTF8.self), on: connection)
            } else if !isComplete, error == nil {
                receive(on: connection, previous: received)
            }
        }
    }

    private static func answer(_ request: String, on connection: NWConnection) {
        // El token caduca en 2100.
        let isAccepted = request.contains(#""password":"secret""#)
        let status = isAccepted ? "200 OK" : "401 Unauthorized"
        let body = isAccepted
            ? #"{"data":{"userId":"1","token":"a.eyJleHAiOjQxMDI0NDQ4MDB9.b","role":"Admin"},"errors":[]}"#
            : #"{"data":null,"errors":[{"errorMessage":"Wrong username or password"}]}"#
        let response = "HTTP/1.1 \(status)\r\nContent-Type: application/json\r\nContent-Length: \(body.utf8.count)\r\nConnection: close\r\n\r\n\(body)"
        connection.send(content: Data(response.utf8), completion: .contentProcessed { _ in connection.cancel() })
    }
}
