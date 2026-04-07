import Foundation
import SwiftUI

// MARK: - AppLanguage enum
// Defined here alongside AppSettings to avoid module-ordering issues.
enum AppLanguage: String, CaseIterable, Identifiable {
    case english            = "en"
    case simplifiedChinese  = "zh-Hans"
    case traditionalChinese = "zh-Hant"
    
    var id: String { rawValue }
    
    var displayName: String {
        switch self {
        case .english:            return "English"
        case .simplifiedChinese:  return "简体中文"
        case .traditionalChinese: return "繁體中文"
        }
    }
    
    var flag: String {
        switch self {
        case .english:            return "🇺🇸"
        case .simplifiedChinese:  return "🇨🇳"
        case .traditionalChinese: return "🇹🇼"
        }
    }
}

// MARK: - AppSettings
class AppSettings: ObservableObject {
    @AppStorage("userName") var userName: String = ""
    @AppStorage("dailyGoalMinutes") var dailyGoalMinutes: Int = 60
    @AppStorage("hasSeenOnboarding") var hasSeenOnboarding: Bool = false
    @AppStorage("accentColorName") var accentColorName: String = "blue"
    @AppStorage("streakCount") var streakCount: Int = 0
    @AppStorage("totalSessions") var totalSessions: Int = 0
    @AppStorage("selectedAvatar") var selectedAvatar: String = "person.fill"
    @AppStorage("appLanguage") var appLanguageCode: String = AppLanguage.english.rawValue
    
    var currentLanguage: AppLanguage {
        AppLanguage(rawValue: appLanguageCode) ?? .english
    }
    
    var accentColor: Color {
        switch accentColorName {
        case "purple": return .purple
        case "green":  return .green
        case "orange": return .orange
        case "pink":   return .pink
        default:       return .blue
        }
    }
}
