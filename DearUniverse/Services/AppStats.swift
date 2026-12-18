
import Foundation

enum AppStats {

    private static let defaults = UserDefaults.standard

    private static let messagesKey = "stats_messages_revealed"
    private static let planetsKey = "stats_planets_viewed"

    static var messagesRevealed: Int {
        defaults.integer(forKey: messagesKey)
    }

    static var planetsViewed: Int {
        viewedPlanetIDs.count
    }

    static var savedDiscoveries: Int {
        FavoritesStore.shared.items.count
    }

    static func recordMessageRevealed() {
        defaults.set(
            messagesRevealed + 1,
            forKey: messagesKey
        )
    }

    static func recordPlanetViewed(id: String) {
        var ids = viewedPlanetIDs
        ids.insert(id)

        defaults.set(
            Array(ids),
            forKey: planetsKey
        )
    }

    private static var viewedPlanetIDs: Set<String> {
        Set(defaults.stringArray(forKey: planetsKey) ?? [])
    }
}
