import Foundation

enum APIError: LocalizedError, Equatable {
    case invalidURL
    case offline
    case badRequest
    case unauthorized
    case missingAPIKey
    case notFound
    case rateLimited
    case server(Int)
    case noData
    case decoding
    case unknown

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "The request address is invalid."
        case .offline:
            return "You're offline. Check your connection and try again."
        case .badRequest:
            return "NASA has no picture for this date. Try another day."
        case .unauthorized:
            return "The API key was rejected. Check your key in Secrets.xcconfig (see README)."
        case .missingAPIKey:
            return "A free Solar System API key is required. Add it to Secrets.xcconfig (see README)."
        case .notFound, .noData:
            return "No data was found for this request."
        case .rateLimited:
            return "Too many requests right now. Try again later, or add your own NASA API key (see README)."
        case .server(let code):
            return "The server had a problem (\(code)). Please try again later."
        case .decoding:
            return "The server sent data in an unexpected format."
        case .unknown:
            return "Something went wrong. Please try again."
        }
    }
}
