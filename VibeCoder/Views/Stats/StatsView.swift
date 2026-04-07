import SwiftUI
import SwiftData
import Charts

enum StatsRange: String, CaseIterable {
    case week = "Week"
    case month = "Month"
    case all = "All Time"
}

struct StatsView: View {
    @Query(sort: \VibeSession.startTime, order: .reverse) private var sessions: [VibeSession]
    @State private var selectedRange: StatsRange = .week
    
    private var filteredSessions: [VibeSession] {
        let now = Date()
        switch selectedRange {
        case .week:
            let cutoff = Calendar.current.date(byAdding: .day, value: -7, to: now)!
            return sessions.filter { $0.startTime >= cutoff }
        case .month:
            let cutoff = Calendar.current.date(byAdding: .month, value: -1, to: now)!
            return sessions.filter { $0.startTime >= cutoff }
        case .all:
            return sessions
        }
    }
    
    private var avgScore: Double {
        guard !filteredSessions.isEmpty else { return 0 }
        return Double(filteredSessions.map(\.vibeScore).reduce(0, +)) / Double(filteredSessions.count)
    }
    
    private var topScore: Int {
        filteredSessions.map(\.vibeScore).max() ?? 0
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    // Range Picker
                    Picker("Range", selection: $selectedRange) {
                        ForEach(StatsRange.allCases, id: \.self) { r in
                            Text(r.rawValue).tag(r)
                        }
                    }
                    .pickerStyle(.segmented)
                    .padding(.horizontal)
                    
                    // Summary Row
                    HStack(spacing: 12) {
                        SummaryCard(value: "\(filteredSessions.count)", label: "Sessions", icon: "play.fill", color: .blue)
                        SummaryCard(value: String(format: "%.1f", avgScore), label: "Avg Score", icon: "star.fill", color: .orange)
                        SummaryCard(value: "\(topScore)", label: "Best Vibe", icon: "crown.fill", color: .purple)
                    }
                    .padding(.horizontal)
                    
                    // Line Chart
                    if filteredSessions.count > 1 {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Vibe Over Time")
                                .font(.headline)
                                .padding(.horizontal)
                            
                            Chart(filteredSessions.sorted(by: { $0.startTime < $1.startTime })) { s in
                                LineMark(
                                    x: .value("Date", s.startTime),
                                    y: .value("Score", s.vibeScore)
                                )
                                .interpolationMethod(.catmullRom)
                                .foregroundStyle(Color.blue.gradient)
                                
                                AreaMark(
                                    x: .value("Date", s.startTime),
                                    y: .value("Score", s.vibeScore)
                                )
                                .interpolationMethod(.catmullRom)
                                .foregroundStyle(Color.blue.opacity(0.08).gradient)
                                
                                PointMark(
                                    x: .value("Date", s.startTime),
                                    y: .value("Score", s.vibeScore)
                                )
                                .foregroundStyle(Color.blue)
                            }
                            .chartYScale(domain: 0...10)
                            .frame(height: 200)
                            .padding(.horizontal)
                        }
                        .padding(.vertical, 12)
                        .background(.regularMaterial)
                        .cornerRadius(16)
                        .padding(.horizontal)
                    }
                    
                    // Bar Chart by score distribution
                    if !filteredSessions.isEmpty {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Score Distribution")
                                .font(.headline)
                                .padding(.horizontal)
                            
                            let dist = scoreDistribution()
                            Chart(dist, id: \.score) { item in
                                BarMark(
                                    x: .value("Score", "\(item.score)"),
                                    y: .value("Count", item.count)
                                )
                                .foregroundStyle(barColor(item.score).gradient)
                                .cornerRadius(6)
                            }
                            .frame(height: 160)
                            .padding(.horizontal)
                        }
                        .padding(.vertical, 12)
                        .background(.regularMaterial)
                        .cornerRadius(16)
                        .padding(.horizontal)
                    }
                    
                    // Session List
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Sessions")
                            .font(.headline)
                            .padding(.horizontal)
                        
                        if filteredSessions.isEmpty {
                            EmptyStateView(icon: "chart.bar", title: "No data", subtitle: "Complete some sessions first.")
                                .padding(.horizontal)
                        } else {
                            ForEach(filteredSessions) { session in
                                RecentSessionRow(session: session)
                                    .padding(.horizontal)
                            }
                        }
                    }
                }
                .padding(.bottom, 32)
            }
            .navigationTitle("Stats")
        }
    }
    
    private func scoreDistribution() -> [(score: Int, count: Int)] {
        var counts = [Int: Int]()
        for s in filteredSessions { counts[s.vibeScore, default: 0] += 1 }
        return (1...10).map { (score: $0, count: counts[$0] ?? 0) }
    }
    
    private func barColor(_ score: Int) -> Color {
        switch score {
        case 9...10: return .green
        case 7...8:  return .blue
        case 5...6:  return .orange
        default:     return .red
        }
    }
}

struct SummaryCard: View {
    let value: String
    let label: String
    let icon: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 6) {
            Image(systemName: icon).foregroundStyle(color)
            Text(value).font(.system(size: 22, weight: .bold, design: .rounded))
            Text(label).font(.caption).foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(14)
        .background(.regularMaterial)
        .cornerRadius(16)
    }
}
