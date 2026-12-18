import Foundation

extension URL {
    /// Builds a URL from an optional string and upgrades `http://` to `https://`.
    static func secure(_ string: String?) -> URL? {
        guard let trimmed = string?.trimmingCharacters(in: .whitespacesAndNewlines), !trimmed.isEmpty else {
            return nil
        }
        let prefix = "http://"
        let upgraded = trimmed.hasPrefix(prefix) ? "https://" + String(trimmed.dropFirst(prefix.count)) : trimmed
        return URL(string: upgraded)
    }
}
