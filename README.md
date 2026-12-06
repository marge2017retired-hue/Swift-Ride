# JJ Rode (JJ RIDE)

An iPhone-first ride-hailing app scaffold built with SwiftUI and MapKit. Firebase is wired as an SDK dependency and initializes when a local Firebase configuration file is present.

## Project layout

- `JJRide/App/` — app entry point and Firebase initialization
- `JJRide/Features/Ride/` — MapKit ride-request screen
- `JJRide/Services/` — Firebase service access
- `JJRide/Info.plist` — app metadata and location permission description
- `Firebase/GoogleService-Info.plist.example` — setup reference only; not a working Firebase config
- `project.yml` — XcodeGen project definition

## Requirements

- Xcode 15 or newer
- iOS 17 or newer
- [XcodeGen](https://github.com/yonaskolb/XcodeGen) (`brew install xcodegen`)
- A Firebase project configured for an iOS app

## Configure Firebase

1. In the Firebase console, create an iOS app using the bundle identifier `com.jjrode.app`.
2. Download its `GoogleService-Info.plist`.
3. Copy the downloaded file to `JJRide/GoogleService-Info.plist`.
4. Open `project.yml`'s directory in Terminal and run:

   ```sh
   xcodegen generate
   open JJRide.xcodeproj
   ```

5. In Xcode, select your development team under **Signing & Capabilities**. Enable **Sign in with Apple** when adding that authentication flow.
6. Build and run on an iPhone or simulator.

The real `GoogleService-Info.plist` is intentionally ignored by Git. Never commit service credentials or private keys. The example file is documentation, not valid credentials. Firebase initialization is skipped if the real plist is missing; the app can still launch, but Firebase-backed features will not work.

## Current scaffold

The home screen shows a MapKit map, the user's location control, a pickup prompt, a sample fare estimate, and a request-ride button. The fare and ride-request interaction are placeholders: live driver matching, routing-based fares, trip persistence, phone OTP, and Apple Sign-In have not been implemented yet. Location access is requested only when the user chooses the map's location control.
