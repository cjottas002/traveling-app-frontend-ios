import Foundation

extension LoginDTO {
    /// `nil` si el token no es un JWT con fecha de caducidad.
    func toSession(username: String) -> Session? {
        guard let expiresAt = expirationDate else { return nil }
        return Session(token: token, username: username, role: role, expiresAt: expiresAt)
    }

    private var expirationDate: Date? {
        struct Claims: Decodable { let exp: TimeInterval }

        let parts = token.split(separator: ".")
        guard parts.count == 3 else { return nil }

        var payload = parts[1].replacingOccurrences(of: "-", with: "+").replacingOccurrences(of: "_", with: "/")
        payload += String(repeating: "=", count: (4 - payload.count % 4) % 4)

        guard let data = Data(base64Encoded: payload),
              let claims = try? JSONDecoder().decode(Claims.self, from: data) else { return nil }
        return Date(timeIntervalSince1970: claims.exp)
    }
}
