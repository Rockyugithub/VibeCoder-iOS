import SwiftUI
import SwiftData

struct HomeView: View {
    @Query(sort: \VibeSession.startTime, order: .reverse) private var sessions: [VibeSession]
    @Environment(\.modelContext) private var modelContext
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(sessions) { session in
                    VStack(alignment: .leading) {
                        HStack {
                            Text("Vibe Score: \(session.vibeScore)/10")
                                .font(.headline)
                                .foregroundColor(.blue)
                            Spacer()
                            Text(session.startTime, format: .dateTime.month().day().hour().minute())
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        if !session.notes.isEmpty {
                            Text(session.notes)
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                    }
                }
                .onDelete(perform: deleteSessions)
            }
            .navigationTitle("VibeCoder History")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: addSession) {
                        Image(systemName: "plus")
                    }
                }
            }
        }
    }
    
    private func addSession() {
        let newSession = VibeSession(vibeScore: Int.random(in: 8...10), notes: "Feeling great and extremely productive!")
        modelContext.insert(newSession)
    }
    
    private func deleteSessions(offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(sessions[index])
        }
    }
}
