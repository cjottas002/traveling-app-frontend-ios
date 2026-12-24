import Foundation

/// Formato comun de las respuestas de la API.
struct APIResponseDTO<Payload: Decodable>: Decodable {
    let data: Payload?
    /// En las listas, el total sin paginar.
    let count: Int?
    let errors: [APIErrorDTO]?
}

struct APIErrorDTO: Decodable {
    let errorMessage: String?
}
