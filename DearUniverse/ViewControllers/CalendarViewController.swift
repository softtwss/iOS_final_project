import UIKit

/// Pick any day since 16 June 1995 and see NASA's picture for it.
final class CalendarViewController: UIViewController {
    @IBOutlet private weak var datePicker: UIDatePicker!
    @IBOutlet private weak var statusView: StatusView!
    @IBOutlet private weak var resultStack: UIStackView!
    @IBOutlet private weak var previewImageView: UIImageView!
    @IBOutlet private weak var titleLabel: UILabel!
    @IBOutlet private weak var dateLabel: UILabel!

    private let service = APODService.shared
    private var currentTask: URLSessionDataTask?
    private var item: APODItem?

    /// The first Astronomy Picture of the Day was published on this date.
    private static let firstPictureDate: Date = {
        DateComponents(calendar: .current, year: 1995, month: 6, day: 16).date ?? .distantPast
    }()

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        datePicker.minimumDate = Self.firstPictureDate
        datePicker.maximumDate = Date()
        datePicker.preferredDatePickerStyle = .compact
        datePicker.tintColor = .dsAccent
        datePicker.removeTarget(self, action: #selector(dateChanged(_:)), for: .valueChanged)
        datePicker.addTarget(self, action: #selector(dateChanged(_:)), for: .valueChanged)
        statusView.onRetry = { [weak self] in
            guard let self else { return }
            self.loadPicture(for: self.datePicker.date)
        }
        loadPicture(for: datePicker.date)
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        // Future dates are never selectable.
        datePicker.maximumDate = Date()
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        guard segue.identifier == SegueID.showDetails,
              let detail = segue.destination as? SpaceDetailViewController else { return }
        detail.item = item
    }

    // MARK: - Loading

    private func loadPicture(for date: Date) {
        currentTask?.cancel()
        item = nil
        let requestedDay = DateFormatter.apiDay.string(from: date)
        resultStack.isHidden = true
        statusView.render(.loading)
        currentTask = service.fetch(date: date) { [weak self] result in
            guard let self, DateFormatter.apiDay.string(from: self.datePicker.date) == requestedDay else { return }
            switch result {
            case .success(let item):
                if item.date == requestedDay { self.show(item) }
                else { self.statusView.render(.error("NASA returned a different date. Please try again.")) }
            case .failure(let error):
                self.statusView.render(.error(error.localizedDescription))
            }
        }
    }

    private func show(_ item: APODItem) {
        self.item = item
        previewImageView.setRemoteImage(item.imageURL)
        titleLabel.text = item.title
        dateLabel.text = item.displayDate
        statusView.render(.content)
        resultStack.isHidden = false
    }

    // MARK: - Actions

    @IBAction private func dateChanged(_ sender: UIDatePicker) {
        loadPicture(for: sender.date)
    }
}
