import UIKit

/// All the characteristics of one planet.
final class PlanetDetailViewController: UIViewController {
    var planet: Planet?

    @IBOutlet private weak var orbView: PlanetOrbView!
    @IBOutlet private weak var nameLabel: UILabel!
    @IBOutlet private weak var subtitleLabel: UILabel!
    @IBOutlet private weak var statsStack: UIStackView!
    @IBOutlet private weak var descriptionLabel: UILabel!

    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.largeTitleDisplayMode = .never
        guard let planet else { return }
        navigationItem.title = planet.displayName
        orbView.planetName = planet.displayName
        nameLabel.text = planet.displayName
        subtitleLabel.text = planet.listSubtitle
        let descriptions = ["Mercury": "The smallest planet and closest to the Sun. Its rocky surface is heavily cratered.", "Venus": "A rocky planet with a dense carbon dioxide atmosphere and extreme greenhouse heating.", "Earth": "Our home planet, with liquid surface oceans and the only known life.", "Mars": "A cold rocky world with iron-rich dust, giant volcanoes and polar ice.", "Jupiter": "The largest planet, a gas giant known for its Great Red Spot.", "Saturn": "A gas giant surrounded by prominent rings of ice and rock.", "Uranus": "An ice giant with a strongly tilted rotation axis and a methane-rich atmosphere.", "Neptune": "The outermost planet, an ice giant with exceptionally strong winds."]
        descriptionLabel.text = descriptions[planet.displayName]
        
        descriptionLabel.backgroundColor = .clear
        descriptionLabel.textColor = .label
        descriptionLabel.isOpaque = false
        
        let rows = planet.stats
        let labels = statsStack.arrangedSubviews.compactMap { $0 as? UILabel }.filter { $0 !== descriptionLabel }
        for (index, label) in labels.enumerated() {

            label.backgroundColor = .clear
            label.textColor = .label
            label.isOpaque = false
            label.numberOfLines = 0

            label.isHidden = index >= rows.count

            if index < rows.count {
                label.text = "\(rows[index].title):  \(rows[index].value)"
            }
        }
        AppStats.recordPlanetViewed(id: planet.id)
    }
}
