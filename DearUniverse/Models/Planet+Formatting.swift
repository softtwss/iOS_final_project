import Foundation

struct PlanetStat {
    let title: String
    let value: String
}

extension Planet {
    var displayName: String { englishName.isEmpty ? name : englishName }

    var moonCount: Int { moons?.count ?? 0 }

    var moonText: String {
        if PlanetService.shared.usingLocalReference && moonCount > 0 {
            return "\(moonCount) listed moon(s)"
        }
        return moonCount == 1 ? "1 moon" : "\(moonCount) moons"
    }

    var massKg: Double? {
        mass.map { $0.massValue * pow(10, Double($0.massExponent)) }
    }

    /// Short line for the list, e.g. "149.6M km from the Sun · 1 moon".
    var listSubtitle: String {
        let distance = semimajorAxis.map { "\(PlanetFormat.decimal($0 / 1_000_000, digits: 1))M km from the Sun" }
        return [distance, moonText].compactMap { $0 }.joined(separator: " · ")
    }

    /// Every characteristic the API gave us, ready to show on the detail screen.
    var stats: [PlanetStat] {
        var rows: [PlanetStat] = []
        func add(_ title: String, _ value: String?) {
            if let value { rows.append(PlanetStat(title: title, value: value)) }
        }
        add("Mass", mass.map { "\(PlanetFormat.decimal($0.massValue, digits: 2)) × 10\(PlanetFormat.superscript($0.massExponent)) kg" })
        add("Diameter", meanRadius.map { "\(PlanetFormat.decimal($0 * 2)) km" })
        add("Gravity", gravity.map { "\(PlanetFormat.decimal($0, digits: 2)) m/s²" })
        add("Density", density.map { "\(PlanetFormat.decimal($0, digits: 2)) g/cm³" })
        add("Escape velocity", escape.map { "\(PlanetFormat.decimal($0 / 1000, digits: 2)) km/s" })
        add("Distance from Sun", semimajorAxis.map { "\(PlanetFormat.decimal($0 / 1_000_000, digits: 1)) million km" })
        add("Orbital period", sideralOrbit.map(PlanetFormat.orbitText))
        add("Rotation period", sideralRotation.map(PlanetFormat.rotationText))
        add("Axial tilt", axialTilt.map { "\(PlanetFormat.decimal($0, digits: 1))°" })
        add("Average temperature", avgTemp.map { "\(PlanetFormat.decimal($0)) K (\(PlanetFormat.decimal($0 - 273.15)) °C)" })
        let temperatures = ["Mercury": "167 °C (mean surface)", "Venus": "464 °C (surface)", "Earth": "15 °C (mean surface)", "Mars": "−65 °C (mean surface)", "Jupiter": "−110 °C (cloud level)", "Saturn": "−140 °C (cloud level)", "Uranus": "−195 °C (cloud level)", "Neptune": "−200 °C (cloud level)"]
        if avgTemp == nil { add("Temperature (approx.)", temperatures[displayName]) }
        add("Moons", moonText)
        return rows
    }
}

private enum PlanetFormat {
    static func decimal(_ value: Double, digits: Int = 0) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.maximumFractionDigits = digits
        formatter.minimumFractionDigits = 0
        return formatter.string(from: NSNumber(value: value)) ?? String(value)
    }

    static func orbitText(days: Double) -> String {
        days < 1000 ? "\(decimal(days, digits: 1)) days" : "\(decimal(days / 365.25, digits: 1)) years"
    }

    static func rotationText(hours: Double) -> String {
        let magnitude = abs(hours)
        let text = magnitude < 48 ? "\(decimal(magnitude, digits: 1)) hours" : "\(decimal(magnitude / 24, digits: 1)) days"
        return hours < 0 ? "\(text) (retrograde)" : text
    }

    static func superscript(_ number: Int) -> String {
        let map: [Character: Character] = [
            "0": "⁰", "1": "¹", "2": "²", "3": "³", "4": "⁴",
            "5": "⁵", "6": "⁶", "7": "⁷", "8": "⁸", "9": "⁹", "-": "⁻"
        ]
        return String(String(number).compactMap { map[$0] })
    }
}
