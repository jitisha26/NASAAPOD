import UIKit

final class ImageDetailViewController: UIViewController {

    private let scrollView = UIScrollView()
    private let imageView = UIImageView()
    private let overlayView = UIView()
    private let titleLabel = UILabel()
    private let dateLabel = UILabel()

    private let imageURL: String
    private let titleText: String
    private let dateText: String
    private let copyright: String?

    init(
        imageURL: String,
        titleText: String,
        dateText: String,
        copyright: String?
    ) {
        self.imageURL = imageURL
        self.titleText = titleText
        self.dateText = dateText
        self.copyright = copyright
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .black
        setupScrollView()
        setupOverlay()
        loadImage()
        addDismissGesture()
    }

    //ScrollView + Zoom
    private func setupScrollView() {

        scrollView.delegate = self
        scrollView.minimumZoomScale = 1.0
        scrollView.maximumZoomScale = 4.0
        scrollView.backgroundColor = .black

        view.addSubview(scrollView)
        scrollView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])

        imageView.contentMode = .scaleAspectFit
        imageView.backgroundColor = .black
        imageView.isUserInteractionEnabled = true

        scrollView.addSubview(imageView)
        imageView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            imageView.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
            imageView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            imageView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),

            imageView.centerXAnchor.constraint(equalTo: scrollView.centerXAnchor),
            imageView.centerYAnchor.constraint(equalTo: scrollView.centerYAnchor)
        ])
    }


    private func setupOverlay() {

        overlayView.backgroundColor = UIColor.black.withAlphaComponent(0.6)

        titleLabel.text = titleText
        titleLabel.textColor = .white
        titleLabel.font = .boldSystemFont(ofSize: 16)
        titleLabel.numberOfLines = 2

        dateLabel.text = dateText
        dateLabel.textColor = .lightGray
        dateLabel.font = .systemFont(ofSize: 13)

        let stack = UIStackView(arrangedSubviews: [titleLabel, dateLabel])
        stack.axis = .vertical
        stack.spacing = 4

        overlayView.addSubview(stack)
        view.addSubview(overlayView)

        overlayView.translatesAutoresizingMaskIntoConstraints = false
        stack.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            overlayView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            overlayView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            overlayView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),

            stack.topAnchor.constraint(equalTo: overlayView.topAnchor, constant: 12),
            stack.leadingAnchor.constraint(equalTo: overlayView.leadingAnchor, constant: 16),
            stack.trailingAnchor.constraint(equalTo: overlayView.trailingAnchor, constant: -16),
            stack.bottomAnchor.constraint(equalTo: overlayView.bottomAnchor, constant: -12)
        ])
    }

    private func loadImage() {
        imageView.loadImage(from: imageURL)
    }

    private func addDismissGesture() {
        let tap = UITapGestureRecognizer(
            target: self,
            action: #selector(dismissSelf)
        )
        view.addGestureRecognizer(tap)
    }

    @objc private func dismissSelf() {
        dismiss(animated: true)
    }
}

//Zoom Delegate
extension ImageDetailViewController: UIScrollViewDelegate {
    func viewForZooming(in scrollView: UIScrollView) -> UIView? {
        imageView
    }
}
