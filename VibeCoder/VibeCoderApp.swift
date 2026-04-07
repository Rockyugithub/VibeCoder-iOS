import SwiftUI
import SwiftData

@main
struct VibeCoderApp: App {
    let container: ModelContainer
    
    init() {
        do {
            container = try ContainerFactory.create()
        } catch {
            fatalError("Failed to create container: \(error)")
        }
    }
    
    var body: some Scene {
        WindowGroup {
            HomeView()
        }
        .modelContainer(container)
    }
}
