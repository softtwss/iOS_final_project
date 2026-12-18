import Foundation

extension Notification.Name {
    static let favoritesDidChange = Notification.Name("DearUniverse.favoritesDidChange")
}

/// Saved discoveries, persisted in UserDefaults and shared by every screen.
final class FavoritesStore {
    static let shared = FavoritesStore()

    private let defaults: UserDefaults
    private let storageKey = "favorite_apod_items"
    private(set) var items: [APODItem]

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        if let data = defaults.data(forKey: storageKey),
           let decoded = try? JSONDecoder().decode([APODItem].self, from: data) {
            items = decoded
        } else {
            items = []
        }
    }

    func isFavorite(_ item: APODItem) -> Bool {
        items.contains { $0.date == item.date }
    }

    /// Adds or removes the item. Returns `true` when it is now saved.
    @discardableResult
    func toggle(_ item: APODItem) -> Bool {
        if let index = items.firstIndex(where: { $0.date == item.date }) {
            items.remove(at: index)
            commit()
            return false
        }
        items.insert(item, at: 0)
        commit()
        return true
    }

    func remove(at index: Int) {
        guard items.indices.contains(index) else { return }
        items.remove(at: index)
        commit()
    }

    private func commit() {
        if let data = try? JSONEncoder().encode(items) {
            defaults.set(data, forKey: storageKey)
        }
        NotificationCenter.default.post(name: .favoritesDidChange, object: self)
    }
}
