import Foundation

@MainActor
final class APODViewModel {

    //Dependencies
    private let service = APODService()

    // State
    var apod: APOD?
    private var lastRequestedDate: String?

    // UI Bindings
    var onUpdate: (() -> Void)?
    var onError: ((String) -> Void)?
    var onLoading: ((Bool) -> Void)?

    // Public API

    /// Loads APOD for today or a selected date
    func loadAPOD(for date: String? = nil) {

        // Validate APOD availability date
        if let date, date < "1995-06-16" {
            onError?(NetworkError.invalidDate.localizedDescription)
            return
        }

        lastRequestedDate = date
        onLoading?(true)

        Task {
            do {
                //API call
                let apod = try await service.fetchAPOD(date: date)

                // Always accept valid API response
                // (image / video decision is UI responsibility)
                self.apod = apod

                self.onUpdate?()

            } catch let error as NetworkError {
                self.onError?(error.localizedDescription)

            } catch {
                self.onError?("Unable to load data from NASA.")
            }
        }
    }

    /// Retry last failed request
    func retry() {
        loadAPOD(for: lastRequestedDate)
    }
}
