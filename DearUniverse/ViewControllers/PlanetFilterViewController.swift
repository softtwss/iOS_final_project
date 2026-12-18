import UIKit

/// Sends the user's sorting choices back to whoever presented this screen.
protocol PlanetFilterViewControllerDelegate: AnyObject {
    func planetFilterViewController(_ controller: PlanetFilterViewController,
                                    didApply options: PlanetFilterOptions)
}

/// Modal "Sort & Filter" sheet for the planet list.
final class PlanetFilterViewController: UIViewController {
    weak var delegate: PlanetFilterViewControllerDelegate?
    var options = PlanetFilterOptions()

    @IBOutlet private weak var sortControl: UISegmentedControl!
    @IBOutlet private weak var descendingSwitch: UISwitch!
    @IBOutlet private weak var moonsSwitch: UISwitch!

    override func viewDidLoad() {
        super.viewDidLoad()
        sheetPresentationController?.detents = [.medium()]
        sortControl.selectedSegmentIndex = options.sortKey.rawValue
        descendingSwitch.isOn = options.isDescending
        moonsSwitch.isOn = options.onlyWithMoons
    }

    @IBAction private func applyTapped(_ sender: Any) {
        let chosen = PlanetFilterOptions(sortKey: PlanetSortKey(rawValue: sortControl.selectedSegmentIndex) ?? .distance,
                                         isDescending: descendingSwitch.isOn,
                                         onlyWithMoons: moonsSwitch.isOn)
        delegate?.planetFilterViewController(self, didApply: chosen)
        dismiss(animated: true)
    }

    @IBAction private func cancelTapped(_ sender: Any) {
        dismiss(animated: true)
    }
}
