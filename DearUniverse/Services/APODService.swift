import Foundation

/// NASA APOD Basic JSON API.
final class APODService {
    static let shared = APODService()
    private let client: NetworkClient
    private let endpoint = "https://science.nasa.gov/wp-json/wp/v2/apod-basic"

    init(client: NetworkClient = .shared) { self.client = client }

    @discardableResult
    func fetch(date: Date? = nil,
               completion: @escaping (Result<APODItem, APIError>) -> Void) -> URLSessionDataTask? {
        if let date {
            let code = DateFormatter.apiDay.string(from: date).replacingOccurrences(of: "-", with: "").dropFirst(2)
            guard let url = URL(string: endpoint + "/" + String(code)) else {
                completion(.failure(.invalidURL)); return nil
            }
            return client.get(url, as: APODItem.self, completion: completion)
        }
        // Latest published entry, even if today's picture is not yet available.
        guard let url = URL(string: endpoint + "?page=1&per_page=1") else {
            completion(.failure(.invalidURL)); return nil
        }
        return client.get(url, as: [APODItem].self) { result in
            switch result {
            case .success(let items):
                if let item = items.first { completion(.success(item)) }
                else { completion(.failure(.noData)) }
            case .failure(let error): completion(.failure(error))
            }
        }
    }
    @discardableResult
    func fetchRecent(
        completion: @escaping (Result<[APODItem], APIError>) -> Void
    ) -> URLSessionDataTask? {

        guard let url = URL(
            string: endpoint + "?page=1&per_page=20"
        ) else {
            completion(.failure(.invalidURL))
            return nil
        }

        return client.get(
            url,
            as: [APODItem].self,
            completion: completion
        )
    }
}
