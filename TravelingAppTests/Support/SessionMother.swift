import Foundation
@testable import TravelingApp

enum SessionMother {
    static func session(expiresAt: Date = .distantFuture) -> Session {
        Session(token: "jwt", username: "admin", role: "Admin", expiresAt: expiresAt)
    }
}
