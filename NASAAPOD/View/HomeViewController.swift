import UIKit

final class HomeViewController: UIViewController {

    // Views
    private let screenView = APODScreenView()

    // Date Formatter
    private let formatter: DateFormatter = {
        let df = DateFormatter()
        df.dateFormat = "yyyy-MM-dd"
        return df
    }()

    // Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setup()
        bind()
    }

    // Setup
    private func setup() {
        view.addSubview(screenView)
        screenView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            screenView.topAnchor.constraint(equalTo: view.topAnchor),
            screenView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            screenView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            screenView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }

    // Bindings
    private func bind() {

        // Date tap → Date picker
        screenView.dateView.onTap = { [weak self] in
            self?.presentDatePicker()
        }

        // Image tap → Full screen image
        screenView.onImageTapped = { [weak self] in
            self?.openImageDetail()
        }
    }

    // Date Picker
    private func presentDatePicker() {

        let alert = UIAlertController(
            title: "Select Date",
            message: nil,
            preferredStyle: .actionSheet
        )

        let picker = UIDatePicker()
        picker.datePickerMode = .date
        picker.preferredDatePickerStyle = .compact   // ✅ KEY FIX

        picker.minimumDate = formatter.date(from: "1995-06-16")
        picker.maximumDate = Date()

        alert.view.addSubview(picker)
        picker.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            picker.centerXAnchor.constraint(equalTo: alert.view.centerXAnchor),
            picker.topAnchor.constraint(equalTo: alert.view.topAnchor, constant: 50),
            picker.bottomAnchor.constraint(equalTo: alert.view.bottomAnchor, constant: -80)
        ])

        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))

        alert.addAction(UIAlertAction(title: "Select", style: .default) { [weak self] _ in
            let dateString = self?.formatter.string(from: picker.date) ?? ""
            self?.screenView.loadAPOD(for: dateString)
        })

        present(alert, animated: true)
    }





    // Image Detail
    private func openImageDetail() {

        guard let apod = screenView.getCurrentAPOD(),
              apod.mediaType == "image" else { return }

        let detailVC = ImageDetailViewController(
            imageURL: apod.hdurl ?? apod.url,
            titleText: apod.title,
            dateText: apod.date,
            copyright: apod.copyright
        )

        detailVC.modalPresentationStyle = .fullScreen
        present(detailVC, animated: true)
    }
}
