
import UIKit

final class DailyMessageViewController: UIViewController {

    @IBOutlet private weak var messageLabel: UILabel!
    @IBOutlet private weak var cardImage: UIImageView!

    private var revealed = false
    private var message = ""

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()

        messageLabel.textColor = .label
        messageLabel.isHidden = true

        cardImage.superview?.isUserInteractionEnabled = true

        cardImage.superview?.addGestureRecognizer(
            UITapGestureRecognizer(
                target: self,
                action: #selector(flip)
            )
        )

        cardImage.superview?.isAccessibilityElement = true
        cardImage.superview?.accessibilityLabel =
            "Tap to reveal your message"
    }

    // MARK: - Card interaction

    @objc private func flip() {

        revealed.toggle()

        if revealed {
            message = DailyMessageLibrary.next(after: message)

            messageLabel.text = message

            AppStats.recordMessageRevealed()
        }

        UIView.transition(
            with: cardImage.superview ?? view,
            duration: 0.5,
            options: .transitionFlipFromRight
        ) {
            self.cardImage.isHidden = self.revealed
            self.messageLabel.isHidden = !self.revealed
        }

        cardImage.superview?.accessibilityLabel =
            revealed ? message : "Tap to reveal your message"
    }
}
