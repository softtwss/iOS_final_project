import UIKit

/// The tabs of the app, in storyboard order.
enum AppTab: Int, CaseIterable {
    case space, daily, planets, profile, calendar, archive

    var title: String {
        switch self {
        case .space: return "Space"
        case .daily: return "Daily Message"
        case .calendar: return "Calendar"
        case .planets: return "Planets"
        case .archive: return "Archive"
        case .profile: return "Profile"
        }
    }

    var symbolName: String {
        switch self {
        case .space: return "sparkles"
        case .daily: return "sparkles.rectangle.stack"
        case .calendar: return "calendar"
        case .planets: return "globe.europe.africa.fill"
        case .archive: return "bookmark.fill"
        case .profile: return "person.crop.circle"
        }
    }
}

/// Segue identifiers used in Main.storyboard.
enum SegueID {
    static let showDetails = "showDetails"
    static let showPlanet = "showPlanet"
    static let showFilter = "showFilter"
}

extension UIViewController {
    func switchToTab(_ tab: AppTab) {
        if tab == .calendar || tab == .archive {
            let identifier = tab == .calendar ? "calendar" : "favorites"
            guard let controller = storyboard?.instantiateViewController(withIdentifier: identifier) else { return }
            navigationController?.pushViewController(controller, animated: true)
        } else {
            tabBarController?.selectedIndex = tab.rawValue
        }
    }
}
