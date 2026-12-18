import Foundation

/// Reads API keys injected from `Config/Config.xcconfig` (and the git-ignored `Secrets.xcconfig`).
enum AppConfig {
    static let demoKey = "DEMO_KEY"

    static var nasaAPIKey: String { value(for: "NASAAPIKey") ?? demoKey }
    static var solarSystemAPIKey: String? { value(for: "SolarSystemAPIKey") }
    static var isUsingDemoKey: Bool { nasaAPIKey == demoKey }

    private static func value(for key: String) -> String? {
        guard let raw = Bundle.main.object(forInfoDictionaryKey: key) as? String else { return nil }
        let trimmed = raw.trimmingCharacters(in: .whitespacesAndNewlines)
        // An unresolved "$(VARIABLE)" means the setting was never defined.
        return (trimmed.isEmpty || trimmed.hasPrefix("$(")) ? nil : trimmed
    }
}
