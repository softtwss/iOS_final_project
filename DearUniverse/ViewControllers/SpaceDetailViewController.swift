import UIKit

/// Full story for one picture. The item is passed in by the previous screen.
final class SpaceDetailViewController: UIViewController {
    var item: APODItem?

    @IBOutlet private weak var imageView: UIImageView!
    @IBOutlet private weak var titleLabel: UILabel!
    @IBOutlet private weak var dateLabel: UILabel!
    @IBOutlet private weak var explanationLabel: UILabel!
    @IBOutlet private weak var infoLabel: UILabel!
    @IBOutlet private weak var favoriteButton: UIButton!
    @IBOutlet private weak var openButton: UIButton!

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.largeTitleDisplayMode = .never
        NotificationCenter.default.addObserver(self,
                                               selector: #selector(favoritesChanged),
                                               name: .favoritesDidChange,
                                               object: nil)
        guard let item else { return }
        configure(with: item)
    }

    // MARK: - Configuration

    private func configure(with item: APODItem) {
        imageView.setRemoteImage(item.imageURL)
        titleLabel.text = item.title
        dateLabel.text = item.displayDate
        explanationLabel.text = item.cleanExplanation
        infoLabel.text = infoText(for: item)
        openButton.isHidden = item.originalURL == nil
        openButton.setTitle(item.isImage ? "Open full-resolution image" : "Open NASA article", for: .normal)
        updateFavoriteButton()
    }

    private func infoText(for item: APODItem) -> String {
        var parts = ["Media: \(item.mediaType)"]
        if let credit = item.credit { parts.append("© \(credit)") }
        if item.hdurl != nil { parts.append("HD available") }
        return parts.joined(separator: " · ")
    }

    private func updateFavoriteButton() {
        guard let item else { return }
        let isSaved = FavoritesStore.shared.isFavorite(item)
        favoriteButton.setTitle(isSaved ? "Saved in Archive ✓" : "Save to Archive", for: .normal)
        favoriteButton.backgroundColor = isSaved ? .dsSky : .dsAccent
    }

    // MARK: - Actions

    @objc private func favoritesChanged() {
        updateFavoriteButton()
    }

    @IBAction private func favoriteTapped(_ sender: Any) {
        guard let item else { return }
        FavoritesStore.shared.toggle(item)
    }

    @IBAction private func openOriginalTapped(_ sender: Any) {
        guard let url = item?.originalURL else { return }
        UIApplication.shared.open(url)
    }
}
