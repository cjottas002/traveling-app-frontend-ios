import Foundation

/// Formato comun de las respuestas de la API.
struct APIResponseDTO<Payload: Decodable>: Decodable {
    let data: Payload?
    let errors: [APIErrorDTO]?
}

struct APIErrorDTO: Decodable {
    let errorMessage: String?
}
