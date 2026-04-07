import WidgetKit
import SwiftUI
import ActivityKit

@main
struct VibeCoderWidget: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: VibeActivityAttributes.self) { context in
            // Lock screen / Banner
            VStack {
                Text(context.attributes.sessionName)
                    .font(.headline)
                Text(context.state.statusMessage)
            }
            .padding()
        } dynamicIsland: { context in
            DynamicIsland {
                DynamicIslandExpandedRegion(.leading) {
                    Text("Vibe")
                }
                DynamicIslandExpandedRegion(.trailing) {
                    Text("\(context.state.vibeScore)/10")
                }
                DynamicIslandExpandedRegion(.bottom) {
                    Text(context.state.statusMessage)
                }
            } compactLeading: {
                Text("V")
            } compactTrailing: {
                Text("\(context.state.vibeScore)")
            } minimal: {
                Text("V")
            }
        }
    }
}
