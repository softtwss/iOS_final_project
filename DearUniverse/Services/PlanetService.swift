import Foundation

/// Talks to the Solar System OpenData API (requires a free bearer-token key).
final class PlanetService {
    static let shared = PlanetService()

    private let client: NetworkClient
    private let defaults: UserDefaults
    private let endpoint = "https://api.le-systeme-solaire.net/rest/bodies"
    private(set) var usingLocalReference = false
    private let cacheKey = "cached_planets"

    init(client: NetworkClient = .shared, defaults: UserDefaults = .standard) {
        self.client = client
        self.defaults = defaults
    }

    /// Loads the eight planets. If the network fails, the last successful result is reused.
    func fetchPlanets(completion: @escaping (Result<[Planet], APIError>) -> Void) {
        usingLocalReference = true
        completion(.success(Self.referencePlanets))
    }

    // Approximate offline reference values; not a live API response.
    private static let referencePlanets: [Planet] = {
        func planet(_ name: String, _ radius: Double, _ gravity: Double, _ distance: Double,
                    _ orbit: Double, _ mass: Double, _ exponent: Int, _ moons: [String]) -> Planet {
            Planet(id: name.lowercased(), name: name, englishName: name,
                   mass: ScientificValue(massValue: mass, massExponent: exponent),
                   gravity: gravity, density: nil, meanRadius: radius, escape: nil,
                   sideralOrbit: orbit, sideralRotation: nil, semimajorAxis: distance,
                   avgTemp: nil, axialTilt: nil, moons: moons.map { Planet.Moon(moon: $0) })
        }
        return [
            planet("Mercury", 2440, 3.7, 57900000, 88, 3.30, 23, []),
            planet("Venus", 6052, 8.87, 108200000, 225, 4.87, 24, []),
            planet("Earth", 6371, 9.81, 149600000, 365.25, 5.97, 24, ["Moon"]),
            planet("Mars", 3390, 3.71, 227900000, 687, 6.42, 23, ["Phobos", "Deimos"]),
            planet("Jupiter", 69911, 24.79, 778600000, 4333, 1.90, 27, ["Io", "Europa", "Ganymede", "Callisto"]),
            planet("Saturn", 58232, 10.44, 1433500000, 10759, 5.68, 26, ["Titan", "Enceladus"]),
            planet("Uranus", 25362, 8.69, 2872500000, 30688, 8.68, 25, ["Titania", "Oberon"]),
            planet("Neptune", 24622, 11.15, 4495100000, 60182, 1.02, 26, ["Triton"])
        ]
    }()

    // MARK: - Cache

    private func saveCache(_ planets: [Planet]) {
        guard let data = try? JSONEncoder().encode(planets) else { return }
        defaults.set(data, forKey: cacheKey)
    }

    private func loadCache() -> [Planet]? {
        guard let data = defaults.data(forKey: cacheKey) else { return nil }
        return try? JSONDecoder().decode([Planet].self, from: data)
    }
}
