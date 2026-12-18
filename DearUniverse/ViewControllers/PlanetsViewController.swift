import UIKit

/// List of the planets, loaded from the Solar System OpenData API.
final class PlanetsViewController: UIViewController {
    @IBOutlet private weak var tableView: UITableView!
    @IBOutlet private weak var statusView: StatusView!

    private var allPlanets: [Planet] = []
    private var visiblePlanets: [Planet] = []
    private var options = PlanetFilterOptions()

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.rowHeight = 92
        tableView.dataSource = self
        tableView.delegate = self
        statusView.onRetry = { [weak self] in self?.loadPlanets() }
        loadPlanets()
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        switch segue.identifier {
        case SegueID.showPlanet:
            (segue.destination as? PlanetDetailViewController)?.planet = sender as? Planet
        case SegueID.showFilter:
            guard let filter = segue.destination as? PlanetFilterViewController else { return }
            filter.options = options
            filter.delegate = self
        default:
            break
        }
    }

    // MARK: - Loading

    private func loadPlanets() {
        tableView.isHidden = true
        statusView.render(.loading)
        PlanetService.shared.fetchPlanets { [weak self] result in
            guard let self else { return }
            switch result {
            case .success(let planets):
                self.navigationItem.prompt = PlanetService.shared.usingLocalReference ? "8 planets • reference data" : nil
                self.allPlanets = planets
                self.refreshList()
                self.statusView.render(.content)
                self.tableView.isHidden = false
            case .failure(let error):
                self.statusView.render(.error(error.localizedDescription))
            }
        }
    }

    func openDiscovery(named name: String) {
        loadViewIfNeeded()
        guard let planet = allPlanets.first(where: { $0.displayName == name }) else { return }
        performSegue(withIdentifier: SegueID.showPlanet, sender: planet)
    }

    private func refreshList() {
        visiblePlanets = options.apply(to: allPlanets)
        tableView.reloadData()
    }
}

// MARK: - UITableViewDataSource

extension PlanetsViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        visiblePlanets.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: PlanetCell.reuseIdentifier,
                                                       for: indexPath) as? PlanetCell,
              visiblePlanets.indices.contains(indexPath.row) else {
            return UITableViewCell()
        }
        cell.configure(with: visiblePlanets[indexPath.row])
        return cell
    }
}

// MARK: - UITableViewDelegate

extension PlanetsViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        guard visiblePlanets.indices.contains(indexPath.row) else { return }
        performSegue(withIdentifier: SegueID.showPlanet, sender: visiblePlanets[indexPath.row])
    }
}

// MARK: - PlanetFilterViewControllerDelegate

extension PlanetsViewController: PlanetFilterViewControllerDelegate {
    func planetFilterViewController(_ controller: PlanetFilterViewController,
                                    didApply options: PlanetFilterOptions) {
        self.options = options
        refreshList()
    }
}
