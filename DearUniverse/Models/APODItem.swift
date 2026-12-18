import UIKit

/// One Astronomy Picture of the Day entry from NASA.
struct APODItem: Codable, Hashable {
    let date: String
    let title: String
    let explanation: String
    let url: String
    let hdurl: String?
    let mediaType: String
    let copyright: String?
    let thumbnailURL: String?

    enum CodingKeys: String, CodingKey {
        case date, title, explanation, url, hdurl, copyright
        case mediaType = "media_type"
        case thumbnailURL = "thumbnail_url"
    }

    var cleanExplanation: String {
        let data = Data(explanation.utf8)
        if let text = try? NSAttributedString(data: data, options: [.documentType: NSAttributedString.DocumentType.html, .characterEncoding: String.Encoding.utf8.rawValue], documentAttributes: nil) {
            return text.string.trimmingCharacters(in: .whitespacesAndNewlines)
        }
        return explanation.replacingOccurrences(of: "<[^>]+>", with: "", options: .regularExpression)
    }

    var isImage: Bool { mediaType == "image" }

    /// Image to display: the picture itself, or the thumbnail when the entry is a video.
    var imageURL: URL? {
        let candidates = isImage ? [url, hdurl, thumbnailURL] : [thumbnailURL, hdurl, url]
        for candidate in candidates {
            guard let raw = candidate, !raw.isEmpty else { continue }
            let resolved = URL(string: raw, relativeTo: URL(string: "https://apod.nasa.gov/apod/"))?.absoluteURL
            if let resolved, ["jpg", "jpeg", "png", "gif", "webp", "avif"].contains(resolved.pathExtension.lowercased()) { return resolved }
        }
        return nil
    }

    /// Full-resolution image when available, otherwise the main link (for videos).
    var originalURL: URL? { isImage ? (URL.secure(hdurl) ?? URL.secure(url)) : URL.secure(url) }

    var displayDate: String {
        guard let parsed = DateFormatter.apiDay.date(from: date) else { return date }
        return DateFormatter.readableDay.string(from: parsed)
    }

    var credit: String? {
        let cleaned = copyright?
            .replacingOccurrences(of: "\n", with: " ")
            .trimmingCharacters(in: .whitespacesAndNewlines)
        return (cleaned?.isEmpty == false) ? cleaned : nil
    }
}
