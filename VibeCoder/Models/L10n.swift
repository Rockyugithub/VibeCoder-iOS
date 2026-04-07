import Foundation

/// Lightweight in-app localization strings.
/// AppLanguage enum is defined in AppSettings.swift.
/// Lightweight in-app localization strings.
/// Add new keys as needed; all three languages must be maintained in sync.
struct L10n {
    // MARK: - Tab Names
    static func tabHome(_ lang: AppLanguage) -> String {
        switch lang {
        case .english:            return "Home"
        case .simplifiedChinese:  return "主页"
        case .traditionalChinese: return "主頁"
        }
    }
    static func tabSession(_ lang: AppLanguage) -> String {
        switch lang {
        case .english:            return "Session"
        case .simplifiedChinese:  return "会话"
        case .traditionalChinese: return "會話"
        }
    }
    static func tabStats(_ lang: AppLanguage) -> String {
        switch lang {
        case .english:            return "Stats"
        case .simplifiedChinese:  return "统计"
        case .traditionalChinese: return "統計"
        }
    }
    static func tabExplore(_ lang: AppLanguage) -> String {
        switch lang {
        case .english:            return "Explore"
        case .simplifiedChinese:  return "探索"
        case .traditionalChinese: return "探索"
        }
    }
    static func tabProfile(_ lang: AppLanguage) -> String {
        switch lang {
        case .english:            return "Profile"
        case .simplifiedChinese:  return "我的"
        case .traditionalChinese: return "我的"
        }
    }
    
    // MARK: - Dashboard
    static func greetingMorning(_ lang: AppLanguage) -> String {
        switch lang {
        case .english:            return "Good Morning"
        case .simplifiedChinese:  return "早上好"
        case .traditionalChinese: return "早上好"
        }
    }
    static func greetingAfternoon(_ lang: AppLanguage) -> String {
        switch lang {
        case .english:            return "Good Afternoon"
        case .simplifiedChinese:  return "下午好"
        case .traditionalChinese: return "下午好"
        }
    }
    static func greetingEvening(_ lang: AppLanguage) -> String {
        switch lang {
        case .english:            return "Good Evening"
        case .simplifiedChinese:  return "晚上好"
        case .traditionalChinese: return "晚上好"
        }
    }
    static func greetingLate(_ lang: AppLanguage) -> String {
        switch lang {
        case .english:            return "Still Coding?"
        case .simplifiedChinese:  return "还在敲代码？"
        case .traditionalChinese: return "還在敲代碼？"
        }
    }
    static func quickStart(_ lang: AppLanguage) -> String {
        switch lang {
        case .english:            return "Start Vibe Session"
        case .simplifiedChinese:  return "开始 Vibe 会话"
        case .traditionalChinese: return "開始 Vibe 會話"
        }
    }
    static func recentSessions(_ lang: AppLanguage) -> String {
        switch lang {
        case .english:            return "Recent Sessions"
        case .simplifiedChinese:  return "最近会话"
        case .traditionalChinese: return "最近會話"
        }
    }
    static func dailyGoal(_ lang: AppLanguage) -> String {
        switch lang {
        case .english:            return "Daily Goal"
        case .simplifiedChinese:  return "今日目标"
        case .traditionalChinese: return "今日目標"
        }
    }
    
    // MARK: - Session
    static func inFlow(_ lang: AppLanguage) -> String {
        switch lang {
        case .english:            return "In Flow"
        case .simplifiedChinese:  return "心流中"
        case .traditionalChinese: return "心流中"
        }
    }
    static func ready(_ lang: AppLanguage) -> String {
        switch lang {
        case .english:            return "Ready"
        case .simplifiedChinese:  return "准备就绪"
        case .traditionalChinese: return "準備就緒"
        }
    }
    static func startSession(_ lang: AppLanguage) -> String {
        switch lang {
        case .english:            return "Start Session"
        case .simplifiedChinese:  return "开始会话"
        case .traditionalChinese: return "開始會話"
        }
    }
    static func endSession(_ lang: AppLanguage) -> String {
        switch lang {
        case .english:            return "End Session"
        case .simplifiedChinese:  return "结束会话"
        case .traditionalChinese: return "結束會話"
        }
    }
    static func initialVibeScore(_ lang: AppLanguage) -> String {
        switch lang {
        case .english:            return "Initial Vibe Score"
        case .simplifiedChinese:  return "初始 Vibe 评分"
        case .traditionalChinese: return "初始 Vibe 評分"
        }
    }
    
    // MARK: - Stats
    static func vibeOverTime(_ lang: AppLanguage) -> String {
        switch lang {
        case .english:            return "Vibe Over Time"
        case .simplifiedChinese:  return "Vibe 趋势"
        case .traditionalChinese: return "Vibe 趨勢"
        }
    }
    static func scoreDistribution(_ lang: AppLanguage) -> String {
        switch lang {
        case .english:            return "Score Distribution"
        case .simplifiedChinese:  return "评分分布"
        case .traditionalChinese: return "評分分佈"
        }
    }
    
    // MARK: - Profile
    static func language(_ lang: AppLanguage) -> String {
        switch lang {
        case .english:            return "Language"
        case .simplifiedChinese:  return "语言"
        case .traditionalChinese: return "語言"
        }
    }
    static func accentColor(_ lang: AppLanguage) -> String {
        switch lang {
        case .english:            return "Accent Color"
        case .simplifiedChinese:  return "主题颜色"
        case .traditionalChinese: return "主題顏色"
        }
    }
    static func avatar(_ lang: AppLanguage) -> String {
        switch lang {
        case .english:            return "Avatar"
        case .simplifiedChinese:  return "头像"
        case .traditionalChinese: return "頭像"
        }
    }
    static func dayStreak(_ lang: AppLanguage) -> String {
        switch lang {
        case .english:            return "Day Streak"
        case .simplifiedChinese:  return "连续天数"
        case .traditionalChinese: return "連續天數"
        }
    }
    static func sessions(_ lang: AppLanguage) -> String {
        switch lang {
        case .english:            return "Sessions"
        case .simplifiedChinese:  return "总次数"
        case .traditionalChinese: return "總次數"
        }
    }
    static func about(_ lang: AppLanguage) -> String {
        switch lang {
        case .english:            return "About"
        case .simplifiedChinese:  return "关于"
        case .traditionalChinese: return "關於"
        }
    }
    static func version(_ lang: AppLanguage) -> String {
        switch lang {
        case .english:            return "Version"
        case .simplifiedChinese:  return "版本"
        case .traditionalChinese: return "版本"
        }
    }
    static func goalMinutesPerDay(_ lang: AppLanguage) -> String {
        switch lang {
        case .english:            return "Minutes per Day"
        case .simplifiedChinese:  return "每日目标分钟数"
        case .traditionalChinese: return "每日目標分鐘數"
        }
    }
}
