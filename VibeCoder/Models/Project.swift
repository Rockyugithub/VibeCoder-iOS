import SwiftData
import Foundation

@Model
public final class Project {
    public var id: UUID
    public var name: String
    public var desc: String
    
    @Relationship(deleteRule: .cascade, inverse: \VibeSession.project)
    public var sessions: [VibeSession] = []
    
    public init(id: UUID = UUID(), name: String, desc: String = "") {
        self.id = id
        self.name = name
        self.desc = desc
    }
}
