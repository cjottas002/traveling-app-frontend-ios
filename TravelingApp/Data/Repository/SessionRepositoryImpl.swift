import Foundation
import Security

/// Guarda la sesion en el Keychain, solo en este dispositivo.
struct SessionRepositoryImpl: SessionRepository {
    struct KeychainError: Error { let status: OSStatus }

    var service = "org.jlortega.TravelingApp.session"

    func load() -> Session? {
        var query = item
        query[kSecReturnData] = true
        var result: CFTypeRef?
        guard SecItemCopyMatching(query as CFDictionary, &result) == errSecSuccess,
              let data = result as? Data else { return nil }
        return try? JSONDecoder().decode(Session.self, from: data)
    }

    func save(_ session: Session) throws {
        var attributes = item
        attributes[kSecValueData] = try JSONEncoder().encode(session)
        attributes[kSecAttrAccessible] = kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly

        clear()
        let status = SecItemAdd(attributes as CFDictionary, nil)
        guard status == errSecSuccess else { throw KeychainError(status: status) }
    }

    func clear() {
        SecItemDelete(item as CFDictionary)
    }

    private var item: [CFString: Any] {
        [
            kSecClass: kSecClassGenericPassword,
            kSecAttrService: service,
            kSecAttrAccount: "session"
        ]
    }
}
