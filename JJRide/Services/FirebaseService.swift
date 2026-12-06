import Foundation
import FirebaseCore

/// Centralizes Firebase startup and provides a safe offline launch when the
/// developer has not added their project-specific GoogleService-Info.plist yet.
enum FirebaseService {
    static func configure() {
        guard FirebaseApp.app() == nil else { return }

        guard Bundle.main.url(forResource: "GoogleService-Info", withExtension: "plist") != nil else {
            print("Firebase is not configured. Add GoogleService-Info.plist to the app target.")
            return
        }

        FirebaseApp.configure()
    }
}
