import Foundation

/// Las reglas que aplica la API a la contraseña de un usuario nuevo.
enum PasswordPolicy {
    private static let minimumLength = 8

    static func accepts(_ password: String) -> Bool {
        password.count >= minimumLength
            && password.contains { ("A"..."Z").contains($0) }
            && password.contains { ("a"..."z").contains($0) }
            && password.contains { ("0"..."9").contains($0) }
    }
}
