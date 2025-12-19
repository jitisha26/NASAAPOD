////
////  APODDateSelectorView.swift
////  NASAAPOD
////
////  Created by Prerna Arya on 18/12/25.
////
//
import UIKit
//
//class APODDateSelectorView: UIView {
//
//    // UI
//    private let dateLabel = UILabel()
//    private let dropdownButton = UIButton(type: .system)
//
//    // Callbacks
//    var onDateSelected: ((String) -> Void)?
//
//    // State
//    private let formatter: DateFormatter = {
//        let df = DateFormatter()
//        df.dateFormat = "yyyy-MM-dd"
//        return df
//    }()
//
//    private var currentDate: Date = Date() {
//        didSet {
//            dateLabel.text = formatter.string(from: currentDate)
//        }
//    }
//
//    // Init
//    override init(frame: CGRect) {
//        super.init(frame: frame)
//        setupUI()
//        currentDate = Date()
//    }
//
//    required init?(coder: NSCoder) {
//        fatalError("init(coder:) has not been implemented")
//    }
//
//    // UI Setup
//    private func setupUI() {
//
//        dateLabel.font = .systemFont(ofSize: 14, weight: .medium)
//        dateLabel.textColor = .secondaryLabel
//
//        dropdownButton.setTitle("▼", for: .normal)
//        dropdownButton.addTarget(self, action: #selector(openDatePicker), for: .touchUpInside)
//
//        let stack = UIStackView(arrangedSubviews: [dateLabel, dropdownButton])
//        stack.axis = .horizontal
//        stack.spacing = 8
//        stack.alignment = .center
//
//        addSubview(stack)
//        stack.translatesAutoresizingMaskIntoConstraints = false
//
//        NSLayoutConstraint.activate([
//            stack.topAnchor.constraint(equalTo: topAnchor),
//            stack.leadingAnchor.constraint(equalTo: leadingAnchor),
//            stack.trailingAnchor.constraint(equalTo: trailingAnchor),
//            stack.bottomAnchor.constraint(equalTo: bottomAnchor)
//        ])
//    }
//
//    // Date Picker
//    @objc private func openDatePicker() {
//
//        let alert = UIAlertController(title: "Select Date",
//                                      message: "\n\n\n\n\n\n\n\n",
//                                      preferredStyle: .actionSheet)
//
//        let datePicker = UIDatePicker()
//        datePicker.datePickerMode = .date
//
//        // NASA constraints
//        datePicker.minimumDate = formatter.date(from: "1995-06-16")
//        datePicker.maximumDate = Date()
//        datePicker.date = currentDate
//
//        if #available(iOS 13.4, *) {
//            datePicker.preferredDatePickerStyle = .wheels
//        }
//
//        alert.view.addSubview(datePicker)
//        datePicker.translatesAutoresizingMaskIntoConstraints = false
//
//        NSLayoutConstraint.activate([
//            datePicker.centerXAnchor.constraint(equalTo: alert.view.centerXAnchor),
//            datePicker.topAnchor.constraint(equalTo: alert.view.topAnchor, constant: 40)
//        ])
//
//        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
//
//        alert.addAction(UIAlertAction(title: "Select", style: .default, handler: { [weak self] _ in
//            guard let self = self else { return }
//            self.currentDate = datePicker.date
//            let dateString = self.formatter.string(from: datePicker.date)
//            self.onDateSelected?(dateString)
//        }))
//
//        UIApplication.shared.windows.first?.rootViewController?
//            .present(alert, animated: true)
//    }
//
//    // Public API
//    func setDate(_ dateString: String) {
//        if let date = formatter.date(from: dateString) {
//            currentDate = date
//        }
//    }
//}

final class APODDateSelectorView: UIView {

    // MARK: - UI
    private let dateLabel = UILabel()
    private let dropdownButton = UIButton(type: .system)

    // MARK: - Callbacks
    /// Triggered when user taps the dropdown
    var onTap: (() -> Void)?

    // MARK: - Formatter
    private let formatter: DateFormatter = {
        let df = DateFormatter()
        df.dateFormat = "yyyy-MM-dd"
        return df
    }()

    // MARK: - State
    private var currentDate: Date = Date() {
        didSet {
            dateLabel.text = formatter.string(from: currentDate)
        }
    }

    // MARK: - Init
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
        currentDate = Date()   // default = today
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - UI Setup
    private func setupUI() {

        dateLabel.font = .systemFont(ofSize: 14, weight: .medium)
        dateLabel.textColor = .secondaryLabel

        dropdownButton.setTitle("▼", for: .normal)
        dropdownButton.addTarget(self,
                                 action: #selector(dropdownTapped),
                                 for: .touchUpInside)

        let stack = UIStackView(arrangedSubviews: [dateLabel, dropdownButton])
        stack.axis = .horizontal
        stack.spacing = 8
        stack.alignment = .center

        addSubview(stack)
        stack.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: topAnchor),
            stack.leadingAnchor.constraint(equalTo: leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: trailingAnchor),
            stack.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }

    // MARK: - Actions
    @objc private func dropdownTapped() {
        onTap?()
    }

    // MARK: - Public API

    /// Used by APODScreenView to sync date when APOD loads
    func setDate(_ dateString: String) {
        if let date = formatter.date(from: dateString) {
            currentDate = date
        }
    }

    /// Option A: renamed method (no conflict)
    func getCurrentDate() -> Date {
        currentDate
    }

    /// Convenience if string is needed
    func getCurrentDateString() -> String {
        formatter.string(from: currentDate)
    }
}
