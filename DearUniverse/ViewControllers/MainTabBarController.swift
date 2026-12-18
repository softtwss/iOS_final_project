import UIKit

/// Gives each tab its title and SF Symbol (the tabs themselves are wired in the storyboard).
final class MainTabBarController: UITabBarController {
    override func viewDidLoad() {
        super.viewDidLoad()
        guard let controllers = viewControllers else { return }
        for tab in AppTab.allCases where controllers.indices.contains(tab.rawValue) {
            controllers[tab.rawValue].tabBarItem = UITabBarItem(title: tab.title,
                                                                image: UIImage(systemName: tab.symbolName),
                                                                tag: tab.rawValue)
        }
    }
}
