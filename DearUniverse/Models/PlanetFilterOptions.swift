import Foundation

/// How the planet list is ordered. Raw values match the segment order on the filter screen.
enum PlanetSortKey: Int, CaseIterable {
    case distance, name, mass, gravity
}

/// Choices made on the Sort & Filter screen and sent back to the planet list.
struct PlanetFilterOptions: Equatable {
    var sortKey: PlanetSortKey = .distance
    var isDescending = false
    var onlyWithMoons = false
}

extension PlanetFilterOptions {
    func apply(to planets: [Planet]) -> [Planet] {
        let candidates = onlyWithMoons ? planets.filter { $0.moonCount > 0 } : planets
        return candidates.sorted { lhs, rhs in
            let (first, second) = isDescending ? (rhs, lhs) : (lhs, rhs)
            return precedes(first, second)
        }
    }

    private func precedes(_ first: Planet, _ second: Planet) -> Bool {
        switch sortKey {
        case .distance:
            return (first.semimajorAxis ?? .greatestFiniteMagnitude) < (second.semimajorAxis ?? .greatestFiniteMagnitude)
        case .name:
            return first.displayName < second.displayName
        case .mass:
            return (first.massKg ?? 0) < (second.massKg ?? 0)
        case .gravity:
            return (first.gravity ?? 0) < (second.gravity ?? 0)
        }
    }
}
