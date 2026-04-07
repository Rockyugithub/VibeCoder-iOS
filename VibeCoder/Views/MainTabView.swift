import SwiftUI

struct MainTabView: View {
    @EnvironmentObject private var settings: AppSettings
    
    private var lang: AppLanguage { settings.currentLanguage }
    
    var body: some View {
        TabView {
            DashboardView()
                .tabItem {
                    Label(L10n.tabHome(lang), systemImage: "house.fill")
                }
            
            SessionView()
                .tabItem {
                    Label(L10n.tabSession(lang), systemImage: "play.rectangle.fill")
                }
            
            StatsView()
                .tabItem {
                    Label(L10n.tabStats(lang), systemImage: "chart.bar.fill")
                }
            
            ExploreView()
                .tabItem {
                    Label(L10n.tabExplore(lang), systemImage: "sparkles")
                }
            
            ProfileView()
                .tabItem {
                    Label(L10n.tabProfile(lang), systemImage: "person.fill")
                }
        }
        .tint(settings.accentColor)
    }
}
