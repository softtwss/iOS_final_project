import Foundation

/// Generic JSON-over-HTTP client. Completion handlers always run on the main thread.
final class NetworkClient {
    static let shared = NetworkClient()

    private let session: URLSession
    private let decoder = JSONDecoder()

    init(session: URLSession = .shared) {
        self.session = session
    }

    @discardableResult
    func get<T: Decodable>(_ url: URL,
                           headers: [String: String] = [:],
                           as type: T.Type,
                           completion: @escaping (Result<T, APIError>) -> Void) -> URLSessionDataTask {
        var request = URLRequest(url: url, timeoutInterval: 20)
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        for (field, value) in headers {
            request.setValue(value, forHTTPHeaderField: field)
        }
        let task = session.dataTask(with: request) { [decoder] data, response, error in
            // A cancelled request was replaced by a newer one; stay silent.
            if let urlError = error as? URLError, urlError.code == .cancelled { return }
            let result = NetworkClient.parse(data: data, response: response, error: error, decoder: decoder, as: T.self)
            DispatchQueue.main.async { completion(result) }
        }
        task.resume()
        return task
    }

    private static func parse<T: Decodable>(data: Data?,
                                            response: URLResponse?,
                                            error: Error?,
                                            decoder: JSONDecoder,
                                            as type: T.Type) -> Result<T, APIError> {
        if let urlError = error as? URLError {
            switch urlError.code {
            case .notConnectedToInternet, .networkConnectionLost, .dataNotAllowed, .timedOut:
                return .failure(.offline)
            default:
                return .failure(.unknown)
            }
        }
        if error != nil { return .failure(.unknown) }
        guard let http = response as? HTTPURLResponse else { return .failure(.unknown) }

        switch http.statusCode {
        case 200..<300: break
        case 400: return .failure(.badRequest)
        case 401, 403: return .failure(.unauthorized)
        case 404: return .failure(.notFound)
        case 429: return .failure(.rateLimited)
        default: return .failure(.server(http.statusCode))
        }

        guard let data else { return .failure(.noData) }
        do {
            return .success(try decoder.decode(type, from: data))
        } catch {
            return .failure(.decoding)
        }
    }
}
