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
    
    // MARK: - Relax
    static func relaxEntry(_ lang: AppLanguage) -> String {
        switch lang {
        case .english:            return "Relax"
        case .simplifiedChinese:  return "放松一下"
        case .traditionalChinese: return "放鬆一下"
        }
    }
    static func relaxEntrySubtitle(_ lang: AppLanguage) -> String {
        switch lang {
        case .english:            return "Meditate and play light stress-relief games"
        case .simplifiedChinese:  return "冥想与轻松小游戏"
        case .traditionalChinese: return "冥想與輕鬆小遊戲"
        }
    }
    static func relaxWelcome(_ lang: AppLanguage) -> String {
        switch lang {
        case .english:            return "Take a breath"
        case .simplifiedChinese:  return "放松一下"
        case .traditionalChinese: return "放鬆一下"
        }
    }
    static func relaxSubtitle(_ lang: AppLanguage) -> String {
        switch lang {
        case .english:            return "A quiet corner for calm and quick stress relief."
        case .simplifiedChinese:  return "这是一个让你冷静下来、缓解压力的角落。"
        case .traditionalChinese: return "這是一個讓你冷靜下來、紓解壓力的角落。"
        }
    }
    static func relaxMeditation(_ lang: AppLanguage) -> String {
        switch lang {
        case .english:            return "Meditation"
        case .simplifiedChinese:  return "冥想练习"
        case .traditionalChinese: return "冥想練習"
        }
    }
    static func relaxMeditationInstruction(_ lang: AppLanguage) -> String {
        switch lang {
        case .english:            return "Follow the breathing timer to reset your focus."
        case .simplifiedChinese:  return "跟随呼吸计时，恢复专注。"
        case .traditionalChinese: return "跟隨呼吸計時，恢復專注。"
        }
    }
    static func relaxMeditationComplete(_ lang: AppLanguage) -> String {
        switch lang {
        case .english:            return "Deeply relaxed"
        case .simplifiedChinese:  return "彻底放松了"
        case .traditionalChinese: return "徹底放鬆了"
        }
    }
    static func relaxStart(_ lang: AppLanguage) -> String {
        switch lang {
        case .english:            return "Start"
        case .simplifiedChinese:  return "开始"
        case .traditionalChinese: return "開始"
        }
    }
    static func relaxStop(_ lang: AppLanguage) -> String {
        switch lang {
        case .english:            return "Stop"
        case .simplifiedChinese:  return "停止"
        case .traditionalChinese: return "停止"
        }
    }
    static func relaxMiniGames(_ lang: AppLanguage) -> String {
        switch lang {
        case .english:            return "Mini Games"
        case .simplifiedChinese:  return "小游戏"
        case .traditionalChinese: return "小遊戲"
        }
    }
    static func relaxMiniGamesInstruction(_ lang: AppLanguage) -> String {
        switch lang {
        case .english:            return "Play a quick button game to relieve tension."
        case .simplifiedChinese:  return "玩一个轻松的小按钮游戏，缓解压力。"
        case .traditionalChinese: return "玩一個輕鬆的小按鈕遊戲，紓解壓力。"
        }
    }
    static func relaxTap(_ lang: AppLanguage) -> String {
        switch lang {
        case .english:            return "Tap Bubble"
        case .simplifiedChinese:  return "点一下气泡"
        case .traditionalChinese: return "點一下氣泡"
        }
    }
    static func relaxChangeColor(_ lang: AppLanguage) -> String {
        switch lang {
        case .english:            return "Change Color"
        case .simplifiedChinese:  return "换个颜色"
        case .traditionalChinese: return "換個顏色"
        }
    }
    static func relaxTapCount(_ lang: AppLanguage) -> String {
        switch lang {
        case .english:            return "Bubbles popped: %d"
        case .simplifiedChinese:  return "已点气泡：%d"
        case .traditionalChinese: return "已點氣泡：%d"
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
