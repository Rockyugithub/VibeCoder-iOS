import Foundation
import SwiftData

@Model
public final class VibeSession {
    public var id: UUID
    public var startTime: Date
    public var endTime: Date?
    public var vibeScore: Int
    public var notes: String
    
    public init(id: UUID = UUID(), startTime: Date = Date(), endTime: Date? = nil, vibeScore: Int = 0, notes: String = "") {
        self.id = id
        self.startTime = startTime
        self.endTime = endTime
        self.vibeScore = vibeScore
        self.notes = notes
    }
}
