
import UIKit

final class FavoritesViewController: UIViewController {

    @IBOutlet private weak var tableView: UITableView!
    @IBOutlet private weak var emptyStack: UIStackView!

    enum Mode {
        case saved
        case recent
    }

    var mode: Mode = .saved

    private var recentItems: [APODItem] = []

    private var items: [APODItem] {
        switch mode {
        case .saved:
            return FavoritesStore.shared.items
        case .recent:
            return recentItems
        }
    }

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()

        tableView.dataSource = self
        tableView.delegate = self

        switch mode {
        case .saved:
            navigationItem.title = "Saved Discoveries"

            NotificationCenter.default.addObserver(
                self,
                selector: #selector(favoritesChanged),
                name: .favoritesDidChange,
                object: nil
            )

            refresh()

        case .recent:
            navigationItem.title = "Recent Discoveries"
            loadRecent()
        }
    }

    // MARK: - Networking

    private func loadRecent() {
        tableView.isHidden = true
        emptyStack.isHidden = true

        let spinner = UIActivityIndicatorView(style: .medium)
        spinner.startAnimating()

        navigationItem.rightBarButtonItem =
            UIBarButtonItem(customView: spinner)

        APODService.shared.fetchRecent { [weak self] result in

            guard let self else { return }

            self.navigationItem.rightBarButtonItem =
                UIBarButtonItem(
                    barButtonSystemItem: .refresh,
                    target: self,
                    action: #selector(self.retryTapped)
                )

            switch result {
            case .success(let items):
                self.recentItems = items

                if items.isEmpty {
                    self.showError("No discoveries found.")
                } else {
                    self.refresh()
                }

            case .failure(let error):
                self.showError(error.localizedDescription)
            }
        }
    }

    @objc private func retryTapped() {
        loadRecent()
    }

    private func showError(_ message: String) {
        let alert = UIAlertController(
            title: "Unable to load discoveries",
            message: message,
            preferredStyle: .alert
        )

        alert.addAction(
            UIAlertAction(
                title: "Try again",
                style: .default
            ) { [weak self] _ in
                self?.loadRecent()
            }
        )

        alert.addAction(
            UIAlertAction(
                title: "Cancel",
                style: .cancel
            )
        )

        present(alert, animated: true)
    }

    // MARK: - Navigation

    override func prepare(
        for segue: UIStoryboardSegue,
        sender: Any?
    ) {
        guard segue.identifier == SegueID.showDetails,
              let detail = segue.destination
                as? SpaceDetailViewController else {
            return
        }

        detail.item = sender as? APODItem
    }

    // MARK: - Updating

    @objc private func favoritesChanged() {
        refresh()
    }

    private func refresh() {
        let isEmpty = items.isEmpty

        emptyStack.isHidden = mode == .recent || !isEmpty
        tableView.isHidden = isEmpty

        tableView.reloadData()
    }

    @IBAction private func discoverTapped(_ sender: Any) {
        navigationController?.popToRootViewController(
            animated: false
        )

        switchToTab(.space)
    }
}

// MARK: - UITableViewDataSource

extension FavoritesViewController: UITableViewDataSource {

    func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {
        items.count
    }

    func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {

        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: FavoriteCell.reuseIdentifier,
            for: indexPath
        ) as? FavoriteCell,
        items.indices.contains(indexPath.row) else {
            return UITableViewCell()
        }

        cell.configure(with: items[indexPath.row])

        return cell
    }

    func tableView(
        _ tableView: UITableView,
        canEditRowAt indexPath: IndexPath
    ) -> Bool {
        mode == .saved
    }

    func tableView(
        _ tableView: UITableView,
        commit editingStyle: UITableViewCell.EditingStyle,
        forRowAt indexPath: IndexPath
    ) {
        if mode == .saved && editingStyle == .delete {
            FavoritesStore.shared.remove(at: indexPath.row)
        }
    }
}

// MARK: - UITableViewDelegate

extension FavoritesViewController: UITableViewDelegate {

    func tableView(
        _ tableView: UITableView,
        didSelectRowAt indexPath: IndexPath
    ) {
        tableView.deselectRow(
            at: indexPath,
            animated: true
        )

        guard items.indices.contains(indexPath.row) else {
            return
        }

        performSegue(
            withIdentifier: SegueID.showDetails,
            sender: items[indexPath.row]
        )
    }
}
