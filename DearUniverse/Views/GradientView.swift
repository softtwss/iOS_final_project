import UIKit

/// A view whose backing layer is a navy-to-purple gradient.
final class GradientView: UIView {
    override class var layerClass: AnyClass { CAGradientLayer.self }

    override init(frame: CGRect) {
        super.init(frame: frame)
        setUp()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setUp()
    }

    override func traitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
        super.traitCollectionDidChange(previousTraitCollection)
        setUp()
    }
    private func setUp() {
        guard let gradient = layer as? CAGradientLayer else { return }
        gradient.colors = [
            UIColor(red: 0.02, green: 0.02, blue: 0.07, alpha: 1).cgColor,
            UIColor.dsBackground.cgColor,
            UIColor(red: 0.24, green: 0.13, blue: 0.42, alpha: 1).cgColor
        ]
        if traitCollection.userInterfaceStyle == .light {
            gradient.colors = [UIColor.white.cgColor, UIColor(red: 0.88, green: 0.83, blue: 0.98, alpha: 1).cgColor]
        }
        gradient.startPoint = CGPoint(x: 0.2, y: 0)
        gradient.endPoint = CGPoint(x: 0.8, y: 1)
    }
}
