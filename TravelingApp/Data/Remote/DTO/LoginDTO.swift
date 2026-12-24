import Foundation

struct LoginDTO: Decodable {
    let token: String
    let role: String?
}
