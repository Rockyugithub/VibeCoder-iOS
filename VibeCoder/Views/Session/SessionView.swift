import SwiftUI
import SwiftData

struct SessionView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var settings: AppSettings
    @StateObject private var liveActivityManager = LiveActivityManager.shared
    
    @State private var vibeScore: Double = 7
    @State private var notes: String = ""
    @State private var sessionName: String = "Focus Session"
    @State private var isActive = false
    @State private var elapsedSeconds = 0
    @State private var timer: Timer?
    
    // Used to dismiss keyboard on demand
    @FocusState private var focusedField: Field?
    enum Field { case name, notes }
    
    private var timeString: String {
        let m = elapsedSeconds / 60
        let s = elapsedSeconds % 60
        return String(format: "%02d:%02d", m, s)
    }
    
    var body: some View {
        NavigationStack {
            // Tap background to dismiss keyboard
            ZStack {
                Color(.systemBackground)
                    .ignoresSafeArea()
                    .onTapGesture { focusedField = nil }
                
                VStack(spacing: 0) {
                    // Session Timer Ring
                    ZStack {
                        Circle()
                            .stroke(Color.blue.opacity(0.1), lineWidth: 16)
                            .frame(width: 220, height: 220)
                        Circle()
                            .trim(from: 0, to: isActive ? min(CGFloat(elapsedSeconds) / 3600, 1) : 0)
                            .stroke(
                                AngularGradient(colors: [.blue, .purple], center: .center),
                                style: StrokeStyle(lineWidth: 16, lineCap: .round)
                            )
                            .frame(width: 220, height: 220)
                            .rotationEffect(.degrees(-90))
                            .animation(.linear, value: elapsedSeconds)
                        
                        VStack(spacing: 4) {
                            Text(timeString)
                                .font(.system(size: 46, weight: .bold, design: .rounded))
                                .monospacedDigit()
                            Text(isActive ? L10n.inFlow(settings.currentLanguage) : L10n.ready(settings.currentLanguage))
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                    }
                    .padding(.top, 40)
                    
                    Spacer()
                    
                    // Controls
                    VStack(spacing: 20) {
                        // Session Name
                        TextField("Session name", text: $sessionName)
                            .textFieldStyle(.roundedBorder)
                            .padding(.horizontal)
                            .focused($focusedField, equals: .name)
                            .onSubmit { focusedField = .notes }
                        
                        // Vibe Score Slider
                        VStack(alignment: .leading, spacing: 8) {
                            HStack {
                                Text(L10n.initialVibeScore(settings.currentLanguage))
                                    .font(.subheadline.bold())
                                Spacer()
                                Text("\(Int(vibeScore))/10")
                                    .font(.subheadline.bold())
                                    .foregroundStyle(.blue)
                            }
                            Slider(value: $vibeScore, in: 1...10, step: 1)
                                .tint(.blue)
                        }
                        .padding(.horizontal)
                        
                        // Notes
                        TextField("Session notes (optional)", text: $notes, axis: .vertical)
                            .textFieldStyle(.roundedBorder)
                            .lineLimit(2...4)
                            .padding(.horizontal)
                            .focused($focusedField, equals: .notes)
                        
                        // Start / Stop Button
                        Button {
                            focusedField = nil   // dismiss keyboard before session starts
                            if isActive { stopSession() } else { startSession() }
                        } label: {
                            HStack {
                                Image(systemName: isActive ? "stop.circle.fill" : "play.circle.fill")
                                    .font(.title2)
                                Text(isActive ? L10n.endSession(settings.currentLanguage) : L10n.startSession(settings.currentLanguage))
                                    .fontWeight(.semibold)
                            }
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(isActive ? Color.red : settings.accentColor)
                            .foregroundStyle(.white)
                            .cornerRadius(16)
                            .padding(.horizontal)
                        }
                        .animation(.spring(), value: isActive)
                    }
                    .padding(.bottom, 40)
                }
            }
            .navigationTitle("Session")
            // Keyboard toolbar "Done" button
            .toolbar {
                ToolbarItemGroup(placement: .keyboard) {
                    Spacer()
                    Button("Done") { focusedField = nil }
                        .fontWeight(.semibold)
                }
            }
        }
    }
    
    private func startSession() {
        isActive = true
        elapsedSeconds = 0
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
            elapsedSeconds += 1
        }
        liveActivityManager.startSession(sessionName: sessionName, initialScore: Int(vibeScore))
    }
    
    private func stopSession() {
        timer?.invalidate()
        timer = nil
        isActive = false
        liveActivityManager.endSession()
        
        let session = VibeSession(
            startTime: Date().addingTimeInterval(-Double(elapsedSeconds)),
            endTime: Date(),
            vibeScore: Int(vibeScore),
            notes: notes.isEmpty ? sessionName : notes
        )
        modelContext.insert(session)
        settings.totalSessions += 1
    }
}
