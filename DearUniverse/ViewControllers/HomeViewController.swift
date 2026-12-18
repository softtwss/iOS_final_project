import UIKit

/// "Space": today's Astronomy Picture of the Day plus shortcuts to the rest of the app.
final class HomeViewController: UIViewController {
    @IBOutlet private weak var greetingLabel: UILabel!
    @IBOutlet private weak var statusView: StatusView!
    @IBOutlet private weak var contentStack: UIStackView!
    @IBOutlet private weak var apodImageView: UIImageView!
    @IBOutlet private weak var titleLabel: UILabel!
    @IBOutlet private weak var dateLabel: UILabel!
    @IBOutlet private weak var summaryLabel: UILabel!
    @IBOutlet private weak var factLabel: UILabel!

    @IBOutlet private weak var discoveryImage: UIImageView!
    @IBOutlet private weak var discoveryButton: UIButton!
    @IBOutlet private weak var discoveryCard: UIStackView!
    private var discovery = SpaceFactLibrary.discoveryOfTheDay()

    private let service = APODService.shared
    private var item: APODItem?

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        greetingLabel.text = "Space yesterday"
        updateDiscovery()
        discoveryCard.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(discoveryTapped)))
        statusView.onRetry = { [weak self] in self?.loadPicture() }
        navigationItem.rightBarButtonItem = UIBarButtonItem(image: UIImage(systemName: "calendar"), style: .plain, target: self, action: #selector(openCalendar))
        
        navigationItem.leftBarButtonItem = UIBarButtonItem(
            image: UIImage(systemName: "list.bullet"),
            style: .plain,
            target: self,
            action: #selector(openRecent)
        )

        navigationItem.leftBarButtonItem?.accessibilityLabel =
            "Recent Discoveries"
        
        loadPicture()
    }
    
    @objc private func openRecent() {

        guard let controller = storyboard?
            .instantiateViewController(
                withIdentifier: "favorites"
            ) as? FavoritesViewController else {
            return
        }

        controller.mode = .recent

        navigationController?.pushViewController(
            controller,
            animated: true
        )
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        updateDiscovery()
    }

    private func updateDiscovery() {
        discovery = SpaceFactLibrary.discoveryOfTheDay()
        factLabel.text = discovery.fact
        discoveryImage.image = UIImage(named: "planet_" + discovery.planet.lowercased())
        discoveryButton.setTitle("Explore " + discovery.planet + "  ›", for: .normal)
    }

    @IBAction private func discoveryTapped() {
        guard let tabs = tabBarController,
              let nav = tabs.viewControllers?[AppTab.planets.rawValue] as? UINavigationController,
              let planets = nav.viewControllers.first as? PlanetsViewController else { return }
        tabs.selectedIndex = AppTab.planets.rawValue
        nav.popToRootViewController(animated: false)
        planets.openDiscovery(named: discovery.planet)
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        guard segue.identifier == SegueID.showDetails,
              let detail = segue.destination as? SpaceDetailViewController else { return }
        detail.item = item
    }

    // MARK: - Loading

    private func loadPicture() {
        contentStack.isHidden = true
        statusView.render(.loading)
        service.fetch(date: Calendar.current.date(byAdding: .day, value: -1, to: Date())) { [weak self] result in
            guard let self else { return }
            switch result {
            case .success(let item):
                self.show(item)
            case .failure(let error):
                self.statusView.render(.error(error.localizedDescription))
            }
        }
    }

    private func show(_ item: APODItem) {
        self.item = item
        apodImageView.setRemoteImage(item.imageURL)
        titleLabel.text = item.title
        dateLabel.text = item.displayDate
        summaryLabel.text = item.cleanExplanation
        statusView.render(.content)
        contentStack.isHidden = false
    }

    private static func greeting() -> String {
        let hour = Calendar.current.component(.hour, from: Date())
        switch hour {
        case 5..<12: return "Good morning, stargazer"
        case 12..<18: return "Good afternoon, stargazer"
        case 18..<23: return "Good evening, stargazer"
        default: return "Good night, stargazer"
        }
    }

    @objc private func openCalendar() { switchToTab(.calendar) }

    // MARK: - Actions

    @IBAction private func dailyTapped(_ sender: Any) { switchToTab(.daily) }

    @IBAction private func calendarTapped(_ sender: Any) {
        switchToTab(.calendar)
    }

    @IBAction private func planetsTapped(_ sender: Any) {
        switchToTab(.planets)
    }
}
