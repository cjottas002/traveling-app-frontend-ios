import Foundation
@testable import TravelingApp

enum DestinationMother {
    static func destination(id: String = "1", name: String = "Alpes Suizos") -> Destination {
        Destination(id: id, name: name, country: "Suiza", category: "mountain", imageURL: URL(string: "https://img"))
    }
}
