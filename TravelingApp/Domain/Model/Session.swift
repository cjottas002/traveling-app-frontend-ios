import Foundation

struct Session: Codable, Equatable {
    let token: String
    let username: String
    let role: String?
    let expiresAt: Date

    func isValid(at date: Date) -> Bool {
        expiresAt > date
    }
}
