import SwiftUI

struct OnboardingView: View {
    @EnvironmentObject private var settings: AppSettings
    @State private var page = 0
    @State private var userName = ""
    @FocusState private var nameFocused: Bool
    
    private let pages: [(icon: String, color: Color, title: String, body: String)] = [
        ("keyboard.fill", .blue,   "Vibe Coding",       "Track your coding flow states, measure your energy, and build the habit of deep-focus programming."),
        ("chart.xyaxis.line", .purple, "Data-Driven Flow", "Beautiful charts, streak calendars, and Siri Shortcuts. Your vibe data is yours — stored locally, always private."),
        ("sparkles", .orange,      "Dynamic Island",    "Live Activities keep your session timer front and center — right in the Dynamic Island while you code."),
    ]
    
    var body: some View {
        ZStack {
            // Background gradient
            LinearGradient(
                colors: [pages[page].color.opacity(0.15), Color(.systemBackground)],
                startPoint: .top, endPoint: .bottom
            )
            .ignoresSafeArea()
            .animation(.easeInOut(duration: 0.5), value: page)
            
            VStack(spacing: 0) {
                // Skip button
                HStack {
                    Spacer()
                    if page < pages.count - 1 {
                        Button("Skip") { page = pages.count - 1 }
                            .foregroundStyle(.secondary)
                            .padding()
                    }
                }
                
                Spacer()
                
                TabView(selection: $page) {
                    ForEach(0..<pages.count, id: \.self) { i in
                        VStack(spacing: 32) {
                            ZStack {
                                Circle()
                                    .fill(pages[i].color.opacity(0.15))
                                    .frame(width: 160, height: 160)
                                Image(systemName: pages[i].icon)
                                    .font(.system(size: 64, weight: .semibold))
                                    .foregroundStyle(pages[i].color)
                            }
                            
                            VStack(spacing: 12) {
                                Text(pages[i].title)
                                    .font(.system(size: 30, weight: .bold, design: .rounded))
                                Text(pages[i].body)
                                    .font(.body)
                                    .foregroundStyle(.secondary)
                                    .multilineTextAlignment(.center)
                                    .padding(.horizontal, 32)
                            }
                        }
                        .tag(i)
                    }
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
                .frame(height: 480)
                
                // Page dots
                HStack(spacing: 8) {
                    ForEach(0..<pages.count, id: \.self) { i in
                        Capsule()
                            .fill(page == i ? pages[page].color : Color.secondary.opacity(0.3))
                            .frame(width: page == i ? 24 : 8, height: 8)
                            .animation(.spring(), value: page)
                    }
                }
                .padding(.top, 20)
                
                Spacer()
                
                // Bottom CTA
                VStack(spacing: 16) {
                    if page == pages.count - 1 {
                        VStack(spacing: 12) {
                            Text("What should we call you?")
                                .font(.headline)
                            TextField("Your name", text: $userName)
                                .textFieldStyle(.roundedBorder)
                                .padding(.horizontal, 40)
                                .focused($nameFocused)
                                .onSubmit { nameFocused = false }
                        }
                        .transition(.move(edge: .bottom).combined(with: .opacity))
                        .animation(.easeInOut, value: page)
                    }
                    
                    Button {
                        if page < pages.count - 1 {
                            withAnimation { page += 1 }
                        } else {
                            settings.userName = userName.isEmpty ? "Coder" : userName
                            settings.hasSeenOnboarding = true
                        }
                    } label: {
                        HStack {
                            Text(page < pages.count - 1 ? "Continue" : "Let's Vibe →")
                                .fontWeight(.semibold)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(pages[page].color)
                        .foregroundStyle(.white)
                        .cornerRadius(16)
                        .padding(.horizontal, 32)
                    }
                }
                .padding(.bottom, 48)
            }
            .toolbar {
                ToolbarItemGroup(placement: .keyboard) {
                    Spacer()
                    Button("Done") { nameFocused = false }
                        .fontWeight(.semibold)
                }
            }
        }
    }
}
