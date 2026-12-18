import UIKit
import PhotosUI
import UserNotifications
final class ProfileViewController: UIViewController, PHPickerViewControllerDelegate {
    @IBOutlet private weak var savedValueLabel: UILabel!
    @IBOutlet private weak var planetsValueLabel: UILabel!
    @IBOutlet private weak var messagesValueLabel: UILabel!
    @IBOutlet private weak var avatarView: UIImageView!
    @IBOutlet private weak var nameLabel: UILabel!
    private let defaults = UserDefaults.standard
    private var avatarURL: URL { FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0].appendingPathComponent("avatar.jpg") }
    
    override func viewDidLoad() {
        super.viewDidLoad()

        if let savedStack = savedValueLabel.superview {
            savedStack.isUserInteractionEnabled = true

            let tap = UITapGestureRecognizer(
                target: self,
                action: #selector(openSaved)
            )

            savedStack.addGestureRecognizer(tap)
        }
    }

    @objc private func openSaved() {
        switchToTab(.archive)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        savedValueLabel.text = "\(AppStats.savedDiscoveries)"
        planetsValueLabel.text = "\(AppStats.planetsViewed)"
        messagesValueLabel.text = "\(AppStats.messagesRevealed)"
        nameLabel.text = defaults.string(forKey: "profileName") ?? "Stargazer"
        refreshAvatar()
    }
    private func refreshAvatar() {
        avatarView.image = UIImage(contentsOfFile: avatarURL.path) ?? UIImage(systemName: "person.crop.circle.fill")
        avatarView.tintColor = .dsAccent
    }
    @IBAction private func changePhoto(_ sender: Any) {
        var config = PHPickerConfiguration()
        config.filter = .images
        config.selectionLimit = 1
        let picker = PHPickerViewController(configuration: config)
        picker.delegate = self
        present(picker, animated: true)
    }
    func picker(_ picker: PHPickerViewController, didFinishPicking results: [PHPickerResult]) {
        picker.dismiss(animated: true)
        guard let provider = results.first?.itemProvider, provider.canLoadObject(ofClass: UIImage.self) else { return }
        provider.loadObject(ofClass: UIImage.self) { [weak self] object, _ in
            guard let image = object as? UIImage else { return }
            DispatchQueue.main.async {
                guard let self else { return }
                let side: CGFloat = 512
                let scale = min(side / max(image.size.width, 1), side / max(image.size.height, 1), 1)
                let size = CGSize(width: image.size.width * scale, height: image.size.height * scale)
                let resized = UIGraphicsImageRenderer(size: size).image { _ in image.draw(in: CGRect(origin: .zero, size: size)) }
                try? resized.jpegData(compressionQuality: 0.85)?.write(to: self.avatarURL, options: .atomic)
                self.refreshAvatar()
            }
        }
    }
    @IBAction private func removePhoto(_ sender: Any) {
        try? FileManager.default.removeItem(at: avatarURL)
        refreshAvatar()
    }
    @IBAction private func editName(_ sender: Any) {
        let alert = UIAlertController(title: "Edit name", message: nil, preferredStyle: .alert)
        alert.addTextField { $0.text = self.nameLabel.text }
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "Save", style: .default) { [weak self, weak alert] _ in
            guard let self, let name = alert?.textFields?.first?.text?.trimmingCharacters(in: .whitespacesAndNewlines), !name.isEmpty else { return }
            self.defaults.set(name, forKey: "profileName")
            self.nameLabel.text = name
        })
        present(alert, animated: true)
    }
    @IBAction private func changeTheme(_ sender: Any) {
        let alert = UIAlertController(title: "Appearance", message: nil, preferredStyle: .alert)
        for (name, style) in [("Light", UIUserInterfaceStyle.light), ("Dark", UIUserInterfaceStyle.dark)] {
            alert.addAction(UIAlertAction(title: name, style: .default) { [weak self] _ in
                self?.defaults.set(style.rawValue, forKey: "appearance")
                self?.view.window?.overrideUserInterfaceStyle = style
            })
        }
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        present(alert, animated: true)
    }
    @IBAction private func notifications(_ sender: Any) {
        let alert = UIAlertController(title: "Daily reminder", message: "Every day at 9:00 AM", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Enable", style: .default) { _ in
            let center = UNUserNotificationCenter.current()
            center.requestAuthorization(options: [.alert, .sound]) { granted, _ in
                guard granted else { return }
                let content = UNMutableNotificationContent()
                content.title = "Dear Universe"
                content.body = "Discover your message for today!"
                content.sound = .default
                let trigger = UNCalendarNotificationTrigger(dateMatching: DateComponents(hour: 9, minute: 0), repeats: true)
                center.add(UNNotificationRequest(identifier: "daily-message", content: content, trigger: trigger))
            }
        })
        alert.addAction(UIAlertAction(title: "Disable", style: .default) { _ in UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: ["daily-message"]) })
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        present(alert, animated: true)
    }
    @IBAction private func openArchiveTapped(_ sender: Any) { switchToTab(.archive) }
}
