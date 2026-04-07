import AppIntents
import SwiftData
import Foundation

struct StartVibeSessionIntent: AppIntent {
    static var title: LocalizedStringResource = "Start Vibe Coding Session"
    static var description = IntentDescription("Starts a new vibe coding session.")
    
    @Parameter(title: "Initial Vibe Score", default: 10)
    var initialScore: Int
    
    func perform() async throws -> some IntentResult {
        // Start Live Activity
        await MainActor.run {
            LiveActivityManager.shared.startSession(sessionName: "Vibe Coding", initialScore: initialScore)
        }
        
        let container = try ContainerFactory.create()
        let context = ModelContext(container)
        
        let newSession = VibeSession(vibeScore: initialScore, notes: "Started via Intent!")
        context.insert(newSession)
        try context.save()
        
        return .result(dialog: "Vibe coding session started and Activity launched!")
    }
}

struct VibeCoderAppShortcuts: AppShortcutsProvider {
    static var appShortcuts: [AppShortcut] {
        AppShortcut(
            intent: StartVibeSessionIntent(),
            phrases: [
                "Start a \(.applicationName) session",
                "Begin vibe coding in \(.applicationName)"
            ],
            shortTitle: "Start Vibe Session",
            systemImageName: "keyboard"
        )
    }
}
