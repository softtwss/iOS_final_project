import UIKit

/// A glowing sphere drawn with a radial gradient, used instead of planet photos.
final class PlanetOrbView: UIView {
    private let gradient = CAGradientLayer()
    private let photo = UIImageView()

    var planetName: String = "" {
        didSet { applyPalette() }
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
        setUp()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setUp()
    }

    private func setUp() {
        gradient.type = .radial
        gradient.startPoint = CGPoint(x: 0.35, y: 0.3)
        gradient.endPoint = CGPoint(x: 1, y: 1)
        layer.addSublayer(gradient)
        photo.contentMode = .scaleAspectFit
        addSubview(photo)
        clipsToBounds = true
        applyPalette()
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        gradient.frame = bounds
        photo.frame = bounds
        layer.cornerRadius = bounds.width / 2
    }

    private func applyPalette() {
        photo.image = UIImage(named: "planet_" + planetName.lowercased())
        gradient.isHidden = photo.image != nil
        let colors = Self.palette(for: planetName)
        gradient.colors = colors.map { $0.cgColor }
    }

    /// Light, base and shadow tones for each planet.
    private static func palette(for name: String) -> [UIColor] {
        func tones(_ light: UInt32, _ base: UInt32, _ shadow: UInt32) -> [UIColor] {
            return [light, base, shadow].map { hex in
                let red = CGFloat((hex >> 16) & 0xFF) / 255.0
                let green = CGFloat((hex >> 8) & 0xFF) / 255.0
                let blue = CGFloat(hex & 0xFF) / 255.0
                return UIColor(red: red, green: green, blue: blue, alpha: 1)
            }
        }
        switch name.lowercased() {
        case "mercury": return tones(0xD9D2C8, 0x9C9388, 0x4A453F)
        case "venus": return tones(0xFFE3A6, 0xD9A55B, 0x6B4524)
        case "earth": return tones(0x8FD3FF, 0x2F7BD9, 0x0E2A5C)
        case "mars": return tones(0xFFB48A, 0xC9593A, 0x5B2013)
        case "jupiter": return tones(0xF3D9B8, 0xC48F5E, 0x5E3A22)
        case "saturn": return tones(0xF7E7B5, 0xD2B36A, 0x6A5526)
        case "uranus": return tones(0xC8F4F7, 0x66C7D1, 0x1F5560)
        case "neptune": return tones(0x9DB6FF, 0x3F5FE0, 0x131E6B)
        default: return tones(0xC9B8FF, 0x7B63E8, 0x2A1B63)
        }
    }
}
