import SwiftUI
import SwiftData

@main
struct VibeCoderApp: App {
    @StateObject private var settings = AppSettings()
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
            Group {
                if settings.hasSeenOnboarding {
                    MainTabView()
                } else {
                    OnboardingView()
                }
            }
            .environmentObject(settings)
            .animation(.easeInOut, value: settings.hasSeenOnboarding)
        }
        .modelContainer(container)
    }
}
