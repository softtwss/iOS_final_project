import UIKit

final class PlanetCell: UITableViewCell {
    static let reuseIdentifier = "PlanetCell"

    @IBOutlet private weak var orbView: PlanetOrbView!
    @IBOutlet private weak var nameLabel: UILabel!
    @IBOutlet private weak var detailLabel: UILabel!

    func configure(with planet: Planet) {
        nameLabel.textColor = .label
        detailLabel.textColor = .secondaryLabel
        orbView.planetName = planet.displayName
        nameLabel.text = planet.displayName
        detailLabel.text = planet.listSubtitle
    }
}
