import SwiftUI
import UIKit
import AudioToolbox

struct RelaxView: View {
    @EnvironmentObject private var settings: AppSettings
    @State private var selectedMeditationMinutes = 2
    @State private var meditationCountdown = 120
    @State private var meditationActive = false
    @State private var tapScore = 0
    @State private var currentColorIndex = 0

    private var lang: AppLanguage { settings.currentLanguage }
    private let palette: [Color] = [.mint, .purple, .teal, .indigo, .pink, .yellow, .cyan, .orange]
    private let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    private var meditationTimeText: String {
        let minutes = meditationCountdown / 60
        let seconds = meditationCountdown % 60
        return String(format: "%d:%02d", minutes, seconds)
    }

    private var activeColor: Color {
        palette[currentColorIndex % palette.count]
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                VStack(alignment: .leading, spacing: 8) {
                    Text(L10n.relaxWelcome(lang))
                        .font(.largeTitle.bold())
                    Text(L10n.relaxSubtitle(lang))
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .padding(.horizontal)

                RelaxCard(title: L10n.relaxMeditation(lang), icon: "wind", color: .purple) {
                    VStack(alignment: .leading, spacing: 16) {
                        Text(L10n.relaxMeditationInstruction(lang))
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        VStack(alignment: .leading, spacing: 10) {
                            HStack {
                                Text(L10n.relaxDuration(lang))
                                Spacer()
                                Text("\(selectedMeditationMinutes) min")
                                    .fontWeight(.semibold)
                            }
                            Stepper(value: $selectedMeditationMinutes, in: 1...10) {
                                Text(L10n.relaxDurationHint(lang, selectedMeditationMinutes))
                            }
                            .disabled(meditationActive)
                            .onChange(of: selectedMeditationMinutes) { newValue in
                                guard !meditationActive else { return }
                                meditationCountdown = newValue * 60
                            }
                        }
                        Text(meditationCountdown > 0 ? meditationTimeText : L10n.relaxMeditationComplete(lang))
                            .font(.system(size: 44, weight: .bold, design: .rounded))
                            .foregroundStyle(.primary)
                        Button {
                            if meditationActive {
                                meditationActive = false
                            } else {
                                if meditationCountdown == 0 || meditationCountdown != selectedMeditationMinutes * 60 {
                                    meditationCountdown = selectedMeditationMinutes * 60
                                }
                                meditationActive = true
                            }
                        } label: {
                            Text(meditationActive ? L10n.relaxStop(lang) : L10n.relaxStart(lang))
                                .fontWeight(.semibold)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(activeColor)
                                .foregroundStyle(.white)
                                .cornerRadius(14)
                        }
                    }
                }
                .padding(.horizontal)

                RelaxCard(title: L10n.relaxMiniGames(lang), icon: "gamecontroller.fill", color: .teal) {
                    VStack(alignment: .leading, spacing: 16) {
                        Text(L10n.relaxMiniGamesInstruction(lang))
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        HStack(spacing: 12) {
                            Button {
                                tapScore += 1
                                playInteractionFeedback()
                            } label: {
                                VStack {
                                    Image(systemName: "circle.fill")
                                        .font(.title)
                                        .foregroundStyle(Color.blue)
                                    Text(L10n.relaxTap(lang))
                                        .font(.headline)
                                }
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(.ultraThinMaterial)
                                .cornerRadius(14)
                            }
                            Button {
                                randomizeColor()
                                playInteractionFeedback()
                            } label: {
                                VStack {
                                    Image(systemName: "eyedropper.halffull")
                                        .font(.title)
                                        .foregroundStyle(activeColor)
                                    Text(L10n.relaxChangeColor(lang))
                                        .font(.headline)
                                }
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(.ultraThinMaterial)
                                .cornerRadius(14)
                            }
                        }
                        HStack(spacing: 8) {
                            Image(systemName: "sparkles")
                                .font(.title3)
                                .foregroundStyle(.secondary)
                            Text(String(format: L10n.relaxTapCount(lang), tapScore))
                                .font(.headline)
                        }
                        .foregroundStyle(.secondary)
                    }
                }
                .padding(.horizontal)

                Spacer(minLength: 32)
            }
            .padding(.top)
        }
        .navigationTitle(L10n.relaxEntry(lang))
        .navigationBarTitleDisplayMode(.inline)
        .onReceive(timer) { _ in
            guard meditationActive else { return }
            if meditationCountdown > 0 {
                meditationCountdown -= 1
            } else {
                meditationActive = false
                playCompletionFeedback()
            }
        }
    }

    private func randomizeColor() {
        var nextIndex = Int.random(in: 0..<palette.count)
        while nextIndex == currentColorIndex && palette.count > 1 {
            nextIndex = Int.random(in: 0..<palette.count)
        }
        currentColorIndex = nextIndex
    }

    private func playInteractionFeedback() {
        let generator = UIImpactFeedbackGenerator(style: .light)
        generator.impactOccurred()
        AudioServicesPlaySystemSound(1104)
    }

    private func playCompletionFeedback() {
        let generator = UINotificationFeedbackGenerator()
        generator.notificationOccurred(.success)
        AudioServicesPlaySystemSound(kSystemSoundID_Vibrate)
        AudioServicesPlaySystemSound(1117)
    }
}

private struct RelaxCard<Content: View>: View {
    let title: String
    let icon: String
    let color: Color
    let content: Content

    init(title: String, icon: String, color: Color, @ViewBuilder content: () -> Content) {
        self.title = title
        self.icon = icon
        self.color = color
        self.content = content()
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            HStack(spacing: 10) {
                Image(systemName: icon)
                    .font(.title2)
                    .foregroundStyle(color)
                Text(title)
                    .font(.headline)
            }
            content
        }
        .padding()
        .background(.regularMaterial)
        .cornerRadius(20)
    }
}

struct RelaxView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStack {
            RelaxView()
                .environmentObject(AppSettings())
        }
    }
}
