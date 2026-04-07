import SwiftData
import Foundation

@Model
public final class VibeTag {
    public var id: UUID
    public var name: String
    public var colorHex: String
    
    // Many-to-many relationship
    @Relationship(inverse: \VibeSession.tags)
    public var sessions: [VibeSession] = []
    
    public init(id: UUID = UUID(), name: String, colorHex: String = "#FF0000") {
        self.id = id
        self.name = name
        self.colorHex = colorHex
    }
}
