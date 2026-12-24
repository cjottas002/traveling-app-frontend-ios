import Foundation

extension DestinationDTO {
    func toDestination() -> Destination {
        Destination(id: id, name: name, country: country, category: category, imageURL: remoteImageURL)
    }

    /// Android guarda algunas imagenes como `local:nombre`, que aqui no existen.
    private var remoteImageURL: URL? {
        guard let imageUrl, let url = URL(string: imageUrl), ["http", "https"].contains(url.scheme) else { return nil }
        return url
    }
}
