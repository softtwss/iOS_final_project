import UIKit
import Kingfisher

final class FavoriteCell: UITableViewCell {
    static let reuseIdentifier = "FavoriteCell"

    @IBOutlet private weak var thumbnailView: UIImageView!
    @IBOutlet private weak var titleLabel: UILabel!
    @IBOutlet private weak var dateLabel: UILabel!

    override func prepareForReuse() {
        super.prepareForReuse()
        // Prevents a recycled cell from briefly showing the previous picture.
        thumbnailView.kf.cancelDownloadTask()
        thumbnailView.image = nil
    }

    func configure(with item: APODItem) {
        thumbnailView.setRemoteImage(item.imageURL)
        titleLabel.text = item.title
        dateLabel.text = item.displayDate
    }
}
