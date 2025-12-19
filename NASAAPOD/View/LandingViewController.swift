//
//  LandingViewController.swift
//  NASAAPOD
//
//  Created by Jitisha Azad on 18/12/25.
//

import UIKit

final class LandingViewController: UIViewController {

    private let titleLabel = UILabel()
    private let imageView = UIImageView()
    private let descriptionLabel = UILabel()
    private let actionButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setupUI()
    }

    private func setupUI() {

        // Title
        titleLabel.text = "NASA APOD"
        titleLabel.font = .boldSystemFont(ofSize: 28)
        titleLabel.textAlignment = .center

        // Static Image
        imageView.contentMode = .scaleAspectFit
        imageView.backgroundColor = .secondarySystemBackground
        imageView.loadImage(
            from: "https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?w=800"
        )

        // Static description
        descriptionLabel.text = """
        Discover the universe!
        Every day NASA shares a stunning image or photograph
        of our cosmos, along with a brief explanation.
        """
        descriptionLabel.numberOfLines = 0
        descriptionLabel.textAlignment = .center
        descriptionLabel.font = .systemFont(ofSize: 16)

        // Button
        actionButton.setTitle("View Today’s Astronomy Picture", for: .normal)
        actionButton.titleLabel?.font = .boldSystemFont(ofSize: 18)
        actionButton.addTarget(self, action: #selector(openAPOD), for: .touchUpInside)

        let stackView = UIStackView(arrangedSubviews: [
            titleLabel,
            imageView,
            descriptionLabel,
            actionButton
        ])

        stackView.axis = .vertical
        stackView.spacing = 20

        view.addSubview(stackView)
        stackView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            stackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            stackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),

            imageView.heightAnchor.constraint(equalToConstant: 220)
        ])
    }

    @objc private func openAPOD() {
        let homeVC = HomeViewController()
        navigationController?.pushViewController(homeVC, animated: true)
    }
}
