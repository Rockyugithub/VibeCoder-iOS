import SwiftUI
import SwiftData

@main
struct VibeCoderApp: App {
    var body: some Scene {
        WindowGroup {
            HomeView()
        }
        .modelContainer(for: VibeSession.self)
    }
}
