import UIKit

/// One "title ........ value" row on the planet detail screen.
final class StatRowView: UIStackView {
    convenience init(title: String, value: String) {
        let titleLabel = UILabel()
        titleLabel.text = title
        titleLabel.font = .systemFont(ofSize: 15)
        titleLabel.textColor = .dsTextSecondary
        titleLabel.setContentHuggingPriority(.required, for: .horizontal)
        titleLabel.setContentCompressionResistancePriority(.required, for: .horizontal)

        let valueLabel = UILabel()
        valueLabel.text = value
        valueLabel.font = .systemFont(ofSize: 15, weight: .semibold)
        valueLabel.textColor = .label
        valueLabel.textAlignment = .right
        valueLabel.numberOfLines = 0

        self.init(arrangedSubviews: [titleLabel, valueLabel])
        axis = .horizontal
        alignment = .firstBaseline
        spacing = 12
    }
}
