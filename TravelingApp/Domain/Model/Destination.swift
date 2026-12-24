import Foundation

struct Destination: Identifiable, Equatable {
    let id: String
    let name: String
    let country: String
    let category: String
    let imageURL: URL?
}
