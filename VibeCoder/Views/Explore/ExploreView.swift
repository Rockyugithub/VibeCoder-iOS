import SwiftUI

struct ExploreView: View {
    @EnvironmentObject private var settings: AppSettings
    
    private let tips = [
        VibeTip(icon: "brain.head.profile", color: .purple, title: "Enter the Zone",
                body: "Block notifications, put on lo-fi music, and set a 25-min Pomodoro before hitting Start. Your vibe score doesn't lie."),
        VibeTip(icon: "drop.fill", color: .blue, title: "Hydration = Higher Vibe",
                body: "Studies show that even mild dehydration lowers cognitive performance by up to 15%. Keep water on your desk."),
        VibeTip(icon: "bed.double.fill", color: .indigo, title: "Sleep is the Cheat Code",
                body: "After 17 hours awake, your coding performance is equivalent to a 0.05% blood alcohol level."),
        VibeTip(icon: "figure.walk", color: .green, title: "Move to Recharge",
                body: "A 5-minute walk between sessions can restore focus better than a cup of coffee. Use your break wisely."),
        VibeTip(icon: "checkmark.seal.fill", color: .orange, title: "Ship, Don't Perfect",
                body: "A good-enough PR merged today is worth more than a perfect one still in your local branch next week."),
        VibeTip(icon: "timer", color: .red, title: "Timeboxing FTW",
                body: "Assign a maximum time to each task. This prevents perfectionism and creates productive urgency."),
    ]
    
    private let quotes = [
        ("Any fool can write code that a computer can understand. Good programmers write code that humans can understand.", "Martin Fowler"),
        ("Code is like humor. When you have to explain it, it's bad.", "Cory House"),
        ("First, solve the problem. Then, write the code.", "John Johnson"),
        ("The best code is no code at all.", "Jeff Atwood"),
    ]
    
    private var todaysQuote: (String, String) {
        let day = Calendar.current.ordinality(of: .day, in: .year, for: Date()) ?? 1
        return quotes[day % quotes.count]
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    quoteSection
                    tipsSection
                    featureSection
                }
                .padding(.bottom, 32)
                .padding(.top, 8)
            }
            .navigationTitle("Explore")
        }
    }
    
    // MARK: - Subviews
    
    private var quoteSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Label("Quote of the Day", systemImage: "quote.bubble.fill")
                .font(.headline)
            
            VStack(alignment: .leading, spacing: 8) {
                Text("\"\(todaysQuote.0)\"")
                    .font(.body.italic())
                Text("— \(todaysQuote.1)")
                    .font(.caption.bold())
                    .foregroundStyle(.secondary)
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(settings.accentColor.opacity(0.1))
            .cornerRadius(16)
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(settings.accentColor.opacity(0.2))
            )
        }
        .padding(.horizontal)
    }
    
    private var tipsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Vibe Coding Tips")
                .font(.headline)
                .padding(.horizontal)
            
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                ForEach(tips) { tip in
                    TipCard(tip: tip)
                }
            }
            .padding(.horizontal)
        }
    }
    
    private var featureSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Did You Know?")
                .font(.headline)
                .padding(.horizontal)
            
            VStack(spacing: 12) {
                FeatureRow(icon: "waveform.path", color: .blue, title: "Dynamic Island", subtitle: "Your Live Activity shows your vibe score in real time right in the Dynamic Island.")
                FeatureRow(icon: "mic.fill", color: .purple, title: "Siri Shortcut", subtitle: "Say 'Start a VibeCoder session' and Siri will log it automatically.")
            }
            .padding(.horizontal)
        }
    }
}

struct VibeTip: Identifiable {
    let id = UUID()
    let icon: String
    let color: Color
    let title: String
    let body: String
}

struct TipCard: View {
    let tip: VibeTip
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Image(systemName: tip.icon)
                .font(.title2)
                .foregroundStyle(tip.color)
            Text(tip.title)
                .font(.subheadline.bold())
                .lineLimit(1)
            Text(tip.body)
                .font(.caption)
                .foregroundStyle(.secondary)
                .lineLimit(4)
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.regularMaterial)
        .cornerRadius(16)
    }
}

struct FeatureRow: View {
    let icon: String
    let color: Color
    let title: String
    let subtitle: String
    
    var body: some View {
        HStack(alignment: .top, spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .fill(color.opacity(0.15))
                    .frame(width: 44, height: 44)
                Image(systemName: icon)
                    .foregroundStyle(color)
            }
            VStack(alignment: .leading, spacing: 2) {
                Text(title).font(.subheadline.bold())
                Text(subtitle).font(.caption).foregroundStyle(.secondary)
            }
        }
        .padding(14)
        .background(.regularMaterial)
        .cornerRadius(16)
    }
}

