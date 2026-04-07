import Foundation
import SwiftData

@Model
public final class VibeSession {
    public var id: UUID
    public var startTime: Date
    public var endTime: Date?
    public var vibeScore: Int
    public var notes: String
    
    public var project: Project?
    public var tags: [VibeTag] = []
    
    public init(id: UUID = UUID(), startTime: Date = Date(), endTime: Date? = nil, vibeScore: Int = 0, notes: String = "", project: Project? = nil) {
        self.id = id
        self.startTime = startTime
        self.endTime = endTime
        self.vibeScore = vibeScore
        self.notes = notes
        self.project = project
    }
}
