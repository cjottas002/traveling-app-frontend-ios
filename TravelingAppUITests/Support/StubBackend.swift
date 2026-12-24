import Foundation
import Network

/// API minima en este mismo equipo, para no depender del backend real.
/// Acepta cualquier usuario con la contraseña `Secret123`, salvo registrar `taken`.
/// El token del usuario `expired` no sirve para pedir los destinos.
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
            // Un GET termina con las cabeceras. El cuerpo de un POST puede llegar despues: termina con la llave del JSON.
            if received.last == UInt8(ascii: "}") || received.suffix(4) == Data("\r\n\r\n".utf8) && received.starts(with: Data("GET".utf8)) {
                answer(String(decoding: received, as: UTF8.self), on: connection)
            } else if !isComplete, error == nil {
                receive(on: connection, previous: received)
            }
        }
    }

    private static func answer(_ request: String, on connection: NWConnection) {
        let (status, body) = request.hasPrefix("GET") ? destinations(for: request) : account(for: request)
        let response = "HTTP/1.1 \(status)\r\nContent-Type: application/json\r\nContent-Length: \(body.utf8.count)\r\nConnection: close\r\n\r\n\(body)"
        connection.send(content: Data(response.utf8), completion: .contentProcessed { _ in connection.cancel() })
    }

    private static func destinations(for request: String) -> (status: String, body: String) {
        guard request.contains("Bearer \(token(signature: "valid"))") else { return ("401 Unauthorized", "") }
        let items = ["Oslo", "Rif"].map { #"{"id":"\#($0)","name":"\#($0)","country":"Somewhere","category":"city","imageUrl":""}"# }
        return ("200 OK", #"{"data":[\#(items.joined(separator: ","))],"count":2,"errors":[]}"#)
    }

    private static func account(for request: String) -> (status: String, body: String) {
        let isRegistration = request.contains("/api/Account/Register")
        let isAccepted = request.contains(#""password":"Secret123""#) && !(isRegistration && request.contains(#""username":"taken""#))
        guard isAccepted else {
            let reason = isRegistration ? "The user already exists" : "Wrong username or password"
            return ("401 Unauthorized", #"{"data":null,"errors":[{"errorMessage":"\#(reason)"}]}"#)
        }

        let signature = request.contains(#""username":"expired""#) ? "expired" : "valid"
        let accepted = isRegistration ? #"{"isRegistered":true}"# : #"{"userId":"1","token":"\#(token(signature: signature))","role":"Admin"}"#
        return ("200 OK", #"{"data":\#(accepted),"errors":[]}"#)
    }

    /// Caduca en 2100.
    private static func token(signature: String) -> String {
        "a.eyJleHAiOjQxMDI0NDQ4MDB9.\(signature)"
    }
}
