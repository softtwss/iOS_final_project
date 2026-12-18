import Foundation

struct PlanetsResponse: Decodable {
    let bodies: [Planet]
}

/// A number written as `value × 10^exponent`, the way the API reports mass.
struct ScientificValue: Codable, Hashable {
    let massValue: Double
    let massExponent: Int
}

/// A planet from the Solar System OpenData API.
struct Planet: Codable, Hashable {
    struct Moon: Codable, Hashable {
        let moon: String
    }

    let id: String
    let name: String
    let englishName: String
    let mass: ScientificValue?
    let gravity: Double?
    let density: Double?
    let meanRadius: Double?
    let escape: Double?
    let sideralOrbit: Double?
    let sideralRotation: Double?
    let semimajorAxis: Double?
    let avgTemp: Double?
    let axialTilt: Double?
    let moons: [Moon]?
}
