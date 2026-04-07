import Foundation
import ActivityKit

public class LiveActivityManager: ObservableObject {
    public static let shared = LiveActivityManager()
    
    @Published public var activity: Activity<VibeActivityAttributes>?
    
    private init() {}
    
    public func startSession(sessionName: String, initialScore: Int) {
        guard ActivityAuthorizationInfo().areActivitiesEnabled else { return }
        
        // End existing if necessary
        endSession()
        
        let attributes = VibeActivityAttributes(sessionName: sessionName)
        let contentState = VibeActivityAttributes.ContentState(vibeScore: initialScore, statusMessage: "Flow state engaged")
        
        do {
            let activity = try Activity.request(
                attributes: attributes,
                content: .init(state: contentState, staleDate: nil),
                pushType: nil
            )
            DispatchQueue.main.async {
                self.activity = activity
            }
        } catch {
            print("Error starting Live Activity: \(error.localizedDescription)")
        }
    }
    
    public func updateSession(score: Int, message: String) {
        guard let activity = activity else { return }
        let newState = VibeActivityAttributes.ContentState(vibeScore: score, statusMessage: message)
        let alertConfiguration = AlertConfiguration(title: "Vibe Update", body: "Current vibe: \(score)/10", sound: .default)
        
        Task {
            await activity.update(
                ActivityContent<VibeActivityAttributes.ContentState>(
                    state: newState,
                    staleDate: nil
                ),
                alertConfiguration: alertConfiguration
            )
        }
    }
    
    public func endSession() {
        Task {
            guard let activity = activity else { return }
            let finalState = VibeActivityAttributes.ContentState(vibeScore: 0, statusMessage: "Session Ended")
            await activity.end(
                ActivityContent(state: finalState, staleDate: nil),
                dismissalPolicy: .immediate
            )
            
            await MainActor.run {
                self.activity = nil
            }
        }
    }
}
