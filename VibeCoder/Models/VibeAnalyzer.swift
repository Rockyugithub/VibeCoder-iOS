import Foundation
import SwiftData

public actor VibeAnalyzer {
    private let container: ModelContainer
    
    public init(container: ModelContainer) {
        self.container = container
    }
    
    public func analyzeRecentVibes() async throws -> Double {
        let context = ModelContext(container)
        let fetchDescriptor = FetchDescriptor<VibeSession>(sortBy: [SortDescriptor(\.startTime, order: .reverse)])
        let sessions = try context.fetch(fetchDescriptor)
        
        guard !sessions.isEmpty else { return 0.0 }
        
        // Simulating heavy asynchronous processing with TaskGroup
        return await withTaskGroup(of: Double.self) { group in
            for session in sessions {
                group.addTask {
                    try? await Task.sleep(nanoseconds: 10_000_000)
                    return Double(session.vibeScore)
                }
            }
            
            var total = 0.0
            var count = 0
            for await score in group {
                total += score
                count += 1
            }
            
            return count > 0 ? total / Double(count) : 0.0
        }
    }
}
