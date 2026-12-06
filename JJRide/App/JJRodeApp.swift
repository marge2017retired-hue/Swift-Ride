import SwiftUI

@main
struct JJRodeApp: App {
    init() {
        FirebaseService.configure()
    }

    var body: some Scene {
        WindowGroup {
            RideMapView()
                .preferredColorScheme(.light)
        }
    }
}
