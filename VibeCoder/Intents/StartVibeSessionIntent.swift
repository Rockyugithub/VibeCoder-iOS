import AppIntents
import Foundation

struct StartVibeSessionIntent: AppIntent {
    static var title: LocalizedStringResource = "Start Vibe Coding Session"
    static var description = IntentDescription("Starts a new vibe coding session.")
    
    @Parameter(title: "Initial Vibe Score", default: 10)
    var initialScore: Int
    
    func perform() async throws -> some IntentResult {
        return .result(dialog: "Vibe coding session started with score \(initialScore)!")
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
