import SwiftUI
import SwiftData
import Charts

struct HomeView: View {
    @Query(sort: \VibeSession.startTime, order: .reverse) private var sessions: [VibeSession]
    @Environment(\.modelContext) private var modelContext
    @State private var averageVibe: Double = 0.0
    
    var body: some View {
        NavigationStack {
            List {
                Section("Analytics") {
                    VStack(alignment: .leading) {
                        Text("Average Vibe: \(String(format: "%.1f", averageVibe))")
                            .font(.headline)
                        
                        Chart(sessions) { session in
                            LineMark(
                                x: .value("Time", session.startTime),
                                y: .value("Score", session.vibeScore)
                            )
                            .interpolationMethod(.catmullRom)
                            .foregroundStyle(.blue.gradient)
                            
                            PointMark(
                                x: .value("Time", session.startTime),
                                y: .value("Score", session.vibeScore)
                            )
                            .foregroundStyle(.blue)
                        }
                        .frame(height: 150)
                        .chartYScale(domain: 0...10)
                    }
                    .padding(.vertical)
                }
                
                Section("Recent Sessions") {
                    ForEach(sessions) { session in
                        VStack(alignment: .leading) {
                            HStack {
                                Text("Vibe: \(session.vibeScore)/10")
                                    .font(.headline)
                                Spacer()
                                Text(session.startTime, format: .dateTime)
                                    .font(.caption)
                            }
                            if !session.notes.isEmpty {
                                Text(session.notes).font(.subheadline)
                            }
                        }
                    }
                    .onDelete(perform: deleteSessions)
                }
            }
            .navigationTitle("VibeCoder")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: addSession) { Image(systemName: "plus") }
                }
            }
            .task {
                await calculateAnalytics()
            }
        }
    }
    
    private func addSession() {
        let newSession = VibeSession(vibeScore: Int.random(in: 1...10), notes: "Manual Session")
        modelContext.insert(newSession)
        Task { await calculateAnalytics() }
    }
    
    private func deleteSessions(offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(sessions[index])
        }
        Task { await calculateAnalytics() }
    }
    
    private func calculateAnalytics() async {
        do {
            let container = try ContainerFactory.create()
            let analyzer = VibeAnalyzer(container: container)
            let avg = try await analyzer.analyzeRecentVibes()
            await MainActor.run {
                self.averageVibe = avg
            }
        } catch {
            print("Failed to calculate: \(error)")
        }
    }
}
