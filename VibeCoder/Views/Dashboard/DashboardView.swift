import SwiftUI
import SwiftData

struct DashboardView: View {
    @EnvironmentObject private var settings: AppSettings
    @Query(sort: \VibeSession.startTime, order: .reverse) private var sessions: [VibeSession]
    @State private var showNewSession = false
    
    private var greeting: String {
        let hour = Calendar.current.component(.hour, from: Date())
        switch hour {
        case 5..<12:  return "Good Morning"
        case 12..<17: return "Good Afternoon"
        case 17..<22: return "Good Evening"
        default:      return "Still Coding?"
        }
    }
    
    private var todaySessions: [VibeSession] {
        let start = Calendar.current.startOfDay(for: Date())
        return sessions.filter { $0.startTime >= start }
    }
    
    private var todayMinutes: Int {
        todaySessions.compactMap { session in
            session.endTime.map { endTime in
                let start = endTime.timeIntervalSince1970 < session.startTime.timeIntervalSince1970 ? endTime : session.startTime
                return Int(endTime.timeIntervalSince(start)) / 60
            }
        }.reduce(0, +)
    }
    
    private var todayAvgVibe: Double {
        guard !todaySessions.isEmpty else { return 0 }
        return Double(todaySessions.map(\.vibeScore).reduce(0, +)) / Double(todaySessions.count)
    }
    
    private var lang: AppLanguage { settings.currentLanguage }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    // Header
                    VStack(alignment: .leading, spacing: 4) {
                        Text(greeting + ",")
                            .font(.title3)
                            .foregroundStyle(.secondary)
                        Text(settings.userName)
                            .font(.system(size: 34, weight: .bold, design: .rounded))
                    }
                    .padding(.horizontal)
                    .padding(.top, 8)
                    
                    // Today's Stats Row
                    HStack(spacing: 12) {
                        StatCard(value: "\(todaySessions.count)",
                                 label: "Sessions",
                                 icon: "play.circle.fill",
                                 color: .blue)
                        StatCard(value: String(format: "%.1f", todayAvgVibe),
                                 label: "Avg Vibe",
                                 icon: "star.fill",
                                 color: .orange)
                        StatCard(value: "\(settings.streakCount)",
                                 label: "Day Streak",
                                 icon: "flame.fill",
                                 color: .red)
                    }
                    .padding(.horizontal)
                    
                    // Daily Goal Card
                    DailyGoalCard(sessions: todaySessions, goalMinutes: settings.dailyGoalMinutes)
                        .padding(.horizontal)
                    
                    NavigationLink {
                        RelaxView()
                    } label: {
                        HStack {
                            VStack(alignment: .leading, spacing: 6) {
                                Text(L10n.relaxEntry(lang))
                                    .font(.headline)
                                Text(L10n.relaxEntrySubtitle(lang))
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }
                            Spacer()
                            Image(systemName: "leaf.fill")
                                .font(.title2)
                                .foregroundStyle(.green)
                        }
                        .padding()
                        .background(.regularMaterial)
                        .cornerRadius(16)
                    }
                    .padding(.horizontal)
                    
                    // Quick Start Button
                    Button {
                        showNewSession = true
                    } label: {
                        HStack {
                            Image(systemName: "bolt.fill")
                            Text("Start Vibe Session")
                                .fontWeight(.semibold)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(settings.accentColor)
                        .foregroundStyle(.white)
                        .cornerRadius(16)
                    }
                    .padding(.horizontal)
                    
                    // Recent Sessions
                    if !sessions.isEmpty {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Recent Sessions")
                                .font(.headline)
                                .padding(.horizontal)
                            
                            ForEach(sessions.prefix(3)) { session in
                                RecentSessionRow(session: session)
                                    .padding(.horizontal)
                            }
                        }
                    } else {
                        EmptyStateView(
                            icon: "keyboard",
                            title: "No sessions yet",
                            subtitle: "Start your first vibe coding session!"
                        )
                        .padding(.horizontal)
                    }
                }
                .padding(.bottom, 32)
            }
            .navigationBarTitleDisplayMode(.inline)
        }
        .sheet(isPresented: $showNewSession) {
            SessionView()
        }
    }
}

// MARK: - Subcomponents

struct StatCard: View {
    let value: String
    let label: String
    let icon: String
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Image(systemName: icon)
                .foregroundStyle(color)
                .font(.title3)
            Text(value)
                .font(.system(size: 22, weight: .bold, design: .rounded))
            Text(label)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(14)
        .background(.regularMaterial)
        .cornerRadius(16)
    }
}

struct DailyGoalCard: View {
    let sessions: [VibeSession]
    let goalMinutes: Int
    
    private var progressFraction: Double {
        let done = Double(sessions.count * 25) // ~25 min per session
        return min(done / Double(goalMinutes), 1.0)
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Label("Daily Goal", systemImage: "target")
                    .font(.subheadline.bold())
                Spacer()
                Text("\(Int(progressFraction * 100))%")
                    .font(.subheadline.bold())
                    .foregroundStyle(.blue)
            }
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color.blue.opacity(0.15))
                        .frame(height: 12)
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color.blue)
                        .frame(width: geo.size.width * progressFraction, height: 12)
                        .animation(.spring(), value: progressFraction)
                }
            }
            .frame(height: 12)
            Text("\(sessions.count) sessions · Goal: \(goalMinutes) min\\/day")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding()
        .background(.regularMaterial)
        .cornerRadius(16)
    }
}

struct RecentSessionRow: View {
    let session: VibeSession
    
    var body: some View {
        HStack {
            ZStack {
                Circle()
                    .fill(vibeColor(session.vibeScore).opacity(0.15))
                    .frame(width: 44, height: 44)
                Text("\(session.vibeScore)")
                    .font(.system(size: 17, weight: .bold, design: .rounded))
                    .foregroundStyle(vibeColor(session.vibeScore))
            }
            VStack(alignment: .leading, spacing: 2) {
                Text(session.notes.isEmpty ? "Vibe Session" : session.notes)
                    .font(.subheadline.bold())
                    .lineLimit(1)
                Text(session.startTime, format: .dateTime.month().day().hour().minute())
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundStyle(.tertiary)
        }
        .padding(12)
        .background(.regularMaterial)
        .cornerRadius(12)
    }
    
    private func vibeColor(_ score: Int) -> Color {
        switch score {
        case 9...10: return .green
        case 7...8:  return .blue
        case 5...6:  return .orange
        default:     return .red
        }
    }
}

struct EmptyStateView: View {
    let icon: String
    let title: String
    let subtitle: String
    
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: icon)
                .font(.system(size: 48))
                .foregroundStyle(.secondary)
            VStack(spacing: 4) {
                Text(title).font(.headline)
                Text(subtitle).font(.subheadline).foregroundStyle(.secondary)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(40)
        .background(.regularMaterial)
        .cornerRadius(20)
    }
}
