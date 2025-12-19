import UIKit

final class APODImageView: UIView {

    private let imageView = UIImageView()

    //Callbacks
    /// Called when user taps on the image
    var onImageTap: (() -> Void)?

    /// Called when image loading finishes (success OR failure)
    var onImageLoaded: (() -> Void)?

    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    //Setup
    private func setup() {

        imageView.contentMode = .scaleAspectFit
        imageView.backgroundColor = .secondarySystemBackground
        imageView.isUserInteractionEnabled = true

        addSubview(imageView)
        imageView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: topAnchor),
            imageView.leadingAnchor.constraint(equalTo: leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: trailingAnchor),
            imageView.bottomAnchor.constraint(equalTo: bottomAnchor),
            imageView.heightAnchor.constraint(equalToConstant: 250)
        ])

        // Tap gesture
        let tapGesture = UITapGestureRecognizer(
            target: self,
            action: #selector(handleImageTap)
        )
        imageView.addGestureRecognizer(tapGesture)
    }

    // Actions
    @objc private func handleImageTap() {
        onImageTap?()
    }

    // Public API

    /// Configure image from URL
    func configure(imageURL: String) {
        imageView.image = nil

        imageView.loadImage(from: imageURL) { [weak self] in
            self?.onImageLoaded?()
        }
    }

    // Used when APOD is a video or image is unavailable
    func showPlaceholder() {
        imageView.image = nil
        imageView.backgroundColor = .secondarySystemBackground
        onImageLoaded?()
    }

    //Used by ImageDetailViewController if needed
    func getImage() -> UIImage? {
        imageView.image
    }
}
