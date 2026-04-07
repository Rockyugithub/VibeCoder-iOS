import SwiftUI

struct ProfileView: View {
    @EnvironmentObject private var settings: AppSettings
    @State private var editingName = false
    @State private var tempName = ""
    
    private var lang: AppLanguage { settings.currentLanguage }
    
    private let avatarOptions = ["person.fill", "person.crop.circle.fill", "star.fill", "bolt.fill", "flame.fill", "leaf.fill", "crown.fill"]
    private let themeOptions: [(name: String, color: Color)] = [
        ("Blue", .blue), ("Purple", .purple), ("Green", .green),
        ("Orange", .orange), ("Pink", .pink)
    ]
    private let goalOptions = [30, 60, 90, 120]
    
    var body: some View {
        NavigationStack {
            List {
                // Profile Header
                Section {
                    VStack(spacing: 16) {
                        ZStack {
                            Circle()
                                .fill(settings.accentColor.opacity(0.15))
                                .frame(width: 90, height: 90)
                            Image(systemName: settings.selectedAvatar)
                                .font(.system(size: 40))
                                .foregroundStyle(settings.accentColor)
                        }
                        
                        if editingName {
                            HStack {
                                TextField("Your name", text: $tempName)
                                    .textFieldStyle(.roundedBorder)
                                    .multilineTextAlignment(.center)
                                Button("Save") {
                                    settings.userName = tempName.isEmpty ? "Coder" : tempName
                                    editingName = false
                                }
                                .buttonStyle(.borderedProminent)
                                .controlSize(.small)
                            }
                            .padding(.horizontal)
                        } else {
                            Button {
                                tempName = settings.userName
                                editingName = true
                            } label: {
                                HStack(spacing: 6) {
                                    Text(settings.userName)
                                        .font(.title2.bold())
                                        .foregroundStyle(.primary)
                                    Image(systemName: "pencil.circle.fill")
                                        .foregroundStyle(.secondary)
                                }
                            }
                        }
                        
                        // Streak and Total
                        HStack(spacing: 32) {
                            VStack {
                                Text("\(settings.streakCount)").font(.title2.bold())
                                Text(L10n.dayStreak(lang)).font(.caption).foregroundStyle(.secondary)
                            }
                            Divider().frame(height: 36)
                            VStack {
                                Text("\(settings.totalSessions)").font(.title2.bold())
                                Text(L10n.sessions(lang)).font(.caption).foregroundStyle(.secondary)
                            }
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 8)
                }
                
                // Language Switcher
                Section(L10n.language(lang)) {
                    ForEach(AppLanguage.allCases) { language in
                        Button {
                            withAnimation(.spring()) {
                                settings.appLanguageCode = language.rawValue
                            }
                        } label: {
                            HStack(spacing: 14) {
                                Text(language.flag)
                                    .font(.title2)
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(language.displayName)
                                        .font(.body)
                                        .foregroundStyle(.primary)
                                }
                                Spacer()
                                if settings.appLanguageCode == language.rawValue {
                                    Image(systemName: "checkmark.circle.fill")
                                        .foregroundStyle(settings.accentColor)
                                        .transition(.scale.combined(with: .opacity))
                                }
                            }
                        }
                    }
                }
                
                // Avatar
                Section(L10n.avatar(lang)) {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            ForEach(avatarOptions, id: \.self) { avatar in
                                Button {
                                    settings.selectedAvatar = avatar
                                } label: {
                                    ZStack {
                                        Circle()
                                            .fill(settings.selectedAvatar == avatar ? settings.accentColor.opacity(0.2) : Color(.systemFill))
                                            .frame(width: 52, height: 52)
                                        Image(systemName: avatar)
                                            .foregroundStyle(settings.selectedAvatar == avatar ? settings.accentColor : .secondary)
                                    }
                                    .overlay(
                                        Circle().stroke(settings.selectedAvatar == avatar ? settings.accentColor : .clear, lineWidth: 2)
                                    )
                                }
                            }
                        }
                        .padding(.vertical, 4)
                    }
                }
                
                // Theme
                Section(L10n.accentColor(lang)) {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            ForEach(themeOptions, id: \.name) { option in
                                Button {
                                    settings.accentColorName = option.name.lowercased()
                                } label: {
                                    ZStack {
                                        Circle()
                                            .fill(option.color)
                                            .frame(width: 36, height: 36)
                                        if settings.accentColorName == option.name.lowercased() {
                                            Image(systemName: "checkmark")
                                                .font(.caption.bold())
                                                .foregroundStyle(.white)
                                        }
                                    }
                                }
                            }
                        }
                        .padding(.vertical, 4)
                    }
                }
                
                // Daily Goal
                Section("Daily Goal") {
                    Picker(L10n.goalMinutesPerDay(lang), selection: $settings.dailyGoalMinutes) {
                        ForEach(goalOptions, id: \.self) { min in
                            Text("\(min) min").tag(min)
                        }
                    }
                    .pickerStyle(.menu)
                }
                
                // About
                Section(L10n.about(lang)) {
                    LabeledContent(L10n.version(lang), value: "1.0.0")
                    LabeledContent("Build", value: "1")
                    Link("Privacy Policy", destination: URL(string: "https://example.com/privacy")!)
                    Link("Contact Support", destination: URL(string: "mailto:support@vibecoder.app")!)
                }
            }
            .navigationTitle(L10n.tabProfile(lang))
        }
    }
}
