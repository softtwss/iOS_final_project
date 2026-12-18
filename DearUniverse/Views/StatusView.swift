import UIKit

enum LoadState: Equatable {
    case loading
    case content
    case error(String)
}

/// Loading and error controls are laid out in Main.storyboard.
final class StatusView: UIStackView {
    @IBOutlet private weak var spinner: UIActivityIndicatorView!
    @IBOutlet private weak var messageLabel: UILabel!
    @IBOutlet private weak var retryButton: UIButton!
    var onRetry: (() -> Void)?

    override func awakeFromNib() {
        super.awakeFromNib()
        spinner.color = .dsAccent
        messageLabel.textColor = .dsTextSecondary
        var configuration = UIButton.Configuration.filled()
        configuration.title = "Try again"
        configuration.baseBackgroundColor = .dsAccent
        configuration.baseForegroundColor = .white
        configuration.cornerStyle = .capsule
        retryButton.configuration = configuration
        render(.content)
    }

    @IBAction private func retryTapped(_ sender: UIButton) { onRetry?() }

    func render(_ state: LoadState) {
        switch state {
        case .loading:
            isHidden = false
            spinner.startAnimating()
            messageLabel.isHidden = true
            retryButton.isHidden = true
        case .content:
            isHidden = true
            spinner.stopAnimating()
        case .error(let message):
            isHidden = false
            spinner.stopAnimating()
            messageLabel.text = message
            messageLabel.isHidden = false
            retryButton.isHidden = false
        }
    }
}
