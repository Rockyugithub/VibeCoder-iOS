import ActivityKit
import Foundation

public struct VibeActivityAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        public var vibeScore: Int
        public var statusMessage: String
        
        public init(vibeScore: Int, statusMessage: String) {
            self.vibeScore = vibeScore
            self.statusMessage = statusMessage
        }
    }
    
    public var sessionName: String
    
    public init(sessionName: String) {
        self.sessionName = sessionName
    }
}
