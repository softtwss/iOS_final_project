import UIKit
import Kingfisher

extension UIImageView {
    /// Loads and caches an image with Kingfisher. A missing URL clears the view.
    func setRemoteImage(_ url: URL?) {
        guard let url else {
            kf.cancelDownloadTask()
            image = nil
            return
        }
        let placeholder: UIImage? = nil
        kf.setImage(with: url, placeholder: placeholder, options: [.transition(.fade(0.25))])
    }
}
