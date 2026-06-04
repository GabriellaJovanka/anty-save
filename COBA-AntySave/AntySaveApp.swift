import SwiftUI
import FirebaseCore

@main
struct AntySaveApp: App {
    init() {
        FirebaseApp.configure()
    }

    var body: some Scene {
        WindowGroup {
            RootView()
        }
    }
}
