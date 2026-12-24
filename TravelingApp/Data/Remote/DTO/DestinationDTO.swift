import Foundation

struct DestinationDTO: Decodable {
    let id: String
    let name: String
    let country: String
    let category: String
    let imageUrl: String?
}
