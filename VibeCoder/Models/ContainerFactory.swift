import SwiftData

public actor ContainerFactory {
    public static func create() throws -> ModelContainer {
        let schema = Schema([
            VibeSession.self,
            Project.self,
            VibeTag.self
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
        return try ModelContainer(for: schema, configurations: [modelConfiguration])
    }
}
