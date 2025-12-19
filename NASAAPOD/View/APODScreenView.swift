import UIKit

final class APODScreenView: UIView {

    // Always Visible Control
    let dateView = APODDateView()

    // Content Views (hide on error/loading)
    private let titleView = APODTitleView()
    private let imageView = APODImageView()
    private let descriptionView = APODDescriptionView()
    private let contentStack = UIStackView()

    // State Views
    private let loader = UIActivityIndicatorView(style: .large)
    private let errorLabel = UILabel()
    private let retryButton = UIButton(type: .system)
    private let errorStack = UIStackView()

    // ViewModel
    private let viewModel = APODViewModel()

    // Callbacks
    var onImageTapped: (() -> Void)?

    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .systemBackground
        setupDateView()
        setupContentStack()
        setupStateUI()
        bind()
        viewModel.loadAPOD() // load today
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // Date View (ALWAYS VISIBLE)
    private func setupDateView() {
        addSubview(dateView)
        dateView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            dateView.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: 16),
            dateView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            dateView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16)
        ])
    }

    // Content Stack
    private func setupContentStack() {
        contentStack.axis = .vertical
        contentStack.spacing = 16

        [titleView, imageView, descriptionView].forEach {
            contentStack.addArrangedSubview($0)
        }

        addSubview(contentStack)
        contentStack.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            contentStack.topAnchor.constraint(equalTo: dateView.bottomAnchor, constant: 16),
            contentStack.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            contentStack.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            contentStack.bottomAnchor.constraint(lessThanOrEqualTo: bottomAnchor)
        ])
    }

    //Loader & Error UI
    private func setupStateUI() {

        // Loader
        loader.hidesWhenStopped = true
        addSubview(loader)
        loader.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            loader.centerXAnchor.constraint(equalTo: centerXAnchor),
            loader.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])

        // Error label
        errorLabel.textColor = .secondaryLabel
        errorLabel.textAlignment = .center
        errorLabel.numberOfLines = 0

        // Retry button
        retryButton.setTitle("Retry", for: .normal)
        retryButton.titleLabel?.font = .boldSystemFont(ofSize: 16)
        retryButton.addTarget(self, action: #selector(retryTapped), for: .touchUpInside)

        errorStack.axis = .vertical
        errorStack.spacing = 12
        errorStack.alignment = .center
        errorStack.isHidden = true

        errorStack.addArrangedSubview(errorLabel)
        errorStack.addArrangedSubview(retryButton)

        addSubview(errorStack)
        errorStack.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            errorStack.centerXAnchor.constraint(equalTo: centerXAnchor),
            errorStack.centerYAnchor.constraint(equalTo: centerYAnchor),
            errorStack.leadingAnchor.constraint(greaterThanOrEqualTo: leadingAnchor, constant: 24),
            errorStack.trailingAnchor.constraint(lessThanOrEqualTo: trailingAnchor, constant: -24)
        ])
    }

    // Binding
    private func bind() {

        // LOADING
        viewModel.onLoading = { [weak self] _ in
            guard let self else { return }
            self.showLoading()
        }

        // SUCCESS
        viewModel.onUpdate = { [weak self] in
            guard let self, let apod = self.viewModel.apod else { return }
            self.showContent()

            self.dateView.configure(date: apod.date)
            self.titleView.configure(title: apod.title)
            self.descriptionView.configure(text: apod.explanation)

            self.imageView.onImageLoaded = {
                self.loader.stopAnimating()
            }

            self.imageView.configure(imageURL: apod.url)
        }

        // ERROR
        viewModel.onError = { [weak self] message in
            guard let self else { return }
            self.showError(message)
        }

        imageView.onImageTap = { [weak self] in
            self?.onImageTapped?()
        }
    }

    // State Helpers
    private func showLoading() {
        contentStack.isHidden = true
        errorStack.isHidden = true
        loader.startAnimating()
    }

    private func showContent() {
        loader.stopAnimating()
        errorStack.isHidden = true
        contentStack.isHidden = false
    }

    private func showError(_ message: String) {
        loader.stopAnimating()
        contentStack.isHidden = true

        errorLabel.text = message
        errorStack.isHidden = false
    }

    // Actions
    @objc private func retryTapped() {
        viewModel.retry()
    }

    // Public API
    func loadAPOD(for date: String) {
        viewModel.loadAPOD(for: date)
    }

    func getCurrentAPOD() -> APOD? {
        viewModel.apod
    }
}
