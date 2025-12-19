# NASA APOD iOS App 

An iOS application built using **UIKit + MVVM** that displays NASA’s *Astronomy Picture of the Day (APOD)*.  
Users can view today’s APOD, select different dates, zoom into images, and handle network and error states gracefully.

---

##  Screenshots
### Landing Screen
<img src="Screenshots/landing.png" width="300">

### APOD Home Screen
<img src="Screenshots/HomePage.png" width="300">

### Date Selection
<img src="Screenshots/Date-Selector.png" width="300">

### APOD from NASA
<img src="Screenshots/APOD-result.png" width="300">

### Image Detail View (Zoom)
<img src="Screenshots/Image-fullscreen.png" width="300">

---

##  Features

- View Astronomy Picture of the Day
- Select APOD for different dates (from 1995-06-16 to today)
- Full-screen image view with pinch-to-zoom
- Loading indicator during network calls
- Error handling with retry support
- MVVM architecture
- Image caching for better performance

---

## Tech Stack

- **Language:** Swift
- **UI Framework:** UIKit
- **Architecture:** MVVM
- **Networking:** URLSession + async/await
- **Image Caching:** NSCache
- **Version Control:** Git & GitHub

---

## Architecture Overview

- **Model:** APOD (Decodable)
- **View:** UIKit-based custom views
- **ViewModel:** Handles API calls, loading, error states
- **Service Layer:** APODService for networking
- **Utilities:** Image caching

---

## API Key Management

- API key is stored securely in `Info.plist`
- `Info.plist` is excluded from version control using `.gitignore`
- No secrets are exposed in the repository

---

## How to Run

1. Clone the repository:
   git clone https://github.com/jitisha26/NASAAPOD.git
   
2. Open the project in Xcode:
    open NASAAPOD.xcodeproj

3. Add your NASA API key:
- Open Info.plist
- Add a new key:
   NASA_API_KEY : YOUR_API_KEY

4. Build & run on simulator or device.

---

##Error Handling

- Network failures
- Invalid date selections
- Missing or non-image APOD responses
- Retry mechanism for failed requests

---

##Acknowledgements

- NASA APOD API : https://api.nasa.gov/
