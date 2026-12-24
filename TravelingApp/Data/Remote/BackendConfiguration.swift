import Foundation

enum BackendConfiguration {
    static let key = "BackendBaseURL"

    /// La URL sale del ajuste de compilacion `BACKEND_BASE_URL`, a traves de
    /// `Info.plist`. El argumento de lanzamiento `-BackendBaseURL` la sustituye.
    static func baseURL(
        defaults: UserDefaults = .standard,
        info: [String: Any] = Bundle.main.infoDictionary ?? [:]
    ) -> URL {
        let value = defaults.string(forKey: key) ?? info[key] as? String ?? ""
        guard let url = URL(string: value), url.host() != nil else {
            preconditionFailure("BACKEND_BASE_URL no es una URL valida: '\(value)'")
        }
        return url
    }
}
