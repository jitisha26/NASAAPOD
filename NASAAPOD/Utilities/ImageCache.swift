import UIKit

//Image Cache
final class ImageCache {
    static let shared = NSCache<NSString, UIImage>()
}

// UIImageView Extension
extension UIImageView {

    /// Loads image asynchronously with caching
    /// - Parameters:
    ///   - urlString: Image URL
    ///   - completion: Called on main thread when loading finishes (success or failure)
    func loadImage(
        from urlString: String,
        completion: (() -> Void)? = nil
    ) {

        // 1. Check cache first
        if let cachedImage = ImageCache.shared.object(forKey: urlString as NSString) {
            self.image = cachedImage
            completion?()
            return
        }

        // 2. Create URL
        guard let url = URL(string: urlString) else {
            completion?()
            return
        }

        // 3. Download image
        URLSession.shared.dataTask(with: url) { data, _, _ in

            DispatchQueue.main.async {

                if let data,
                   let image = UIImage(data: data) {

                    // Cache image
                    ImageCache.shared.setObject(image, forKey: urlString as NSString)
                    self.image = image
                }

                // Notify completion EVEN if image fails
                completion?()
            }

        }.resume()
    }
}
