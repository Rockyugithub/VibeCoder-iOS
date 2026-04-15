# VibeCoder iOS — 使用文档

## 🎯 App 简介

**VibeCoder** 是一款专为程序员设计的编程状态追踪工具，帮助你量化"心流状态"（Vibe），建立深度工作习惯，分析专注趋势。

应用还新增“放松一下”入口，支持简短冥想与轻松解压小游戏，帮助你在高强度工作间隙快速恢复状态。

> **Vibe Coding** = 以高度意图驱动的方式编程，让 AI 和工具帮你高效实现目标，而不是花大量时间在样板代码上。

---

## 🏗️ 技术架构亮点

| 框架 | 用途 |
|------|------|
| **SwiftUI** | 全声明式 UI，支持路由和动画 |
| **SwiftData** | 本地持久化（VibeSession / Project / VibeTag 关系模型） |
| **ActivityKit** | Live Activities，实时灵动岛显示打码计时 |
| **AppIntents** | Siri 语音快捷指令，可直接写入数据库 |
| **Swift Charts** | 趋势折线图 + 评分分布柱状图 |
| **Swift Concurrency (actor)** | `VibeAnalyzer` 异步分析历史 Vibe 均值，不阻塞主线程 |
| **xcodegen** | 用 `project.yml` 即代码生成 `.xcodeproj` |

---

## 📱 页面功能说明

### 1. 引导页（首次启动）
- 3 屏滑动引导，介绍 App 核心功能
- 最后一屏输入昵称，完成后进入主界面
- 使用 `@AppStorage` 记录"是否已引导"，重启不再重复显示

### 2. 🏠 主页（Dashboard）
- 根据当前时间显示个性化问候（早上好 / 下午好 / 晚上好）
- **今日统计卡片**：会话次数、平均 Vibe 评分、连续打卡天数
- **每日目标进度条**：基于已完成会话与目标分钟数计算完成率
- **快速开始**按钮：直接弹出新建 Session 面板
- **放松一下**入口：进入冥想计时与轻松小游戏，帮助你短暂放松和释放压力
- **最近会话列表**：按时间倒序展示，带色彩评分徽章（绿/蓝/橙/红对应 10-9 / 8-7 / 6-5 / 4-1）

### 3. ▶️ 会话（Session）
- **圆形计时环**：优雅动画展示本次会话时长（最多显示1小时进度）
- **灵动岛**：点击"开始"后自动通过 `ActivityKit` 升起灵动岛，实时显示 Vibe 评分和状态
- **Vibe 评分滑块**：1-10 分，开始前设定本次状态
- **会话名称 & 备注**：记录本次会话内容
- **键盘收起**：点击空白区域或键盘上方 Done 按钮均可收起键盘

### 4. 📊 统计（Stats）
- **时间范围切换**：周 / 月 / 全部
- **三大指标卡**：总会话数、平均 Vibe 分、最高单次 Vibe
- **Vibe 趋势折线图**：使用 `Swift Charts`，Catmull-Rom 曲线平滑插值 + 区域渐变填充
- **评分分布柱状图**：每个分值（1-10）的会话次数分布，自动按分值染色

### 5. ✨ 探索（Explore）
- **每日格言**：按日期轮换展示编程名言（马丁·福勒 / 杰夫·阿特伍德等）
- **Vibe 编程技巧**：6 个带 icon 的卡片（专注策略、睡眠/水分建议、番茄工作法等）
- **系统功能科普**：灵动岛 & Siri 快捷指令使用说明

### 6. 👤 我的（Profile）
- **头像选择**：7 种系统图标可选
- **昵称编辑**：点击铅笔图标进入编辑，保存即生效
- **语言切换**：支持 🇺🇸 English / 🇨🇳 简体中文 / 🇹🇼 繁體中文，即时生效
- **主题颜色**：5 种主色调（蓝/紫/绿/橙/粉），影响整个 App 的 tint color
- **每日目标**：30 / 60 / 90 / 120 分钟 / 天
- **关于**：版本号、隐私政策、联系支持

---

## 🗣️ Siri 快捷指令使用方式

1. 前往「设置 → Siri 与搜索」，添加 VibeCoder 快捷指令
2. 或直接对 Siri 说：
   - **"Start a VibeCoder session"**
   - **"Begin vibe coding in VibeCoder"**
3. Siri 会在后台创建一条新 Session 记录，并返回确认语音

---

## 🏝️ 灵动岛使用方式

1. 在 Session 页面点击 **Start Session**
2. 灵动岛自动升起，显示会话名和 Vibe 评分
3. 展开灵动岛可看到完整状态信息
4. 点击 **End Session** 后灵动岛自动关闭

> ⚠️ 灵动岛仅在支持 Dynamic Island 的机型（iPhone 14 Pro 及以上）上可见，其他机型显示为锁屏条幅。

---

## 📦 本地运行方式

```bash
# 克隆仓库
git clone git@github.com:Rockyugithub/VibeCoder-iOS.git
cd VibeCoder-iOS

# 安装 xcodegen（已有可跳过）
brew install xcodegen

# 生成 Xcode 项目
xcodegen generate

# 用 Xcode 打开
open VibeCoder.xcodeproj
```

在 Xcode 中选择你的 Simulator 或真机，点击 ▶️ Run 即可。

---

## 📁 项目结构

```
VibeCoder/
├── project.yml                    # xcodegen 项目定义
├── Shared/
│   └── VibeActivityAttributes.swift  # LiveActivity 数据结构（主App和Widget共享）
├── VibeCoder/
│   ├── Models/
│   │   ├── AppSettings.swift      # @AppStorage 全局配置 + AppLanguage 枚举
│   │   ├── VibeSession.swift      # SwiftData 核心模型
│   │   ├── Project.swift          # SwiftData 项目模型（与Session关联）
│   │   ├── VibeTag.swift          # SwiftData 标签模型（多对多）
│   │   ├── ContainerFactory.swift # SwiftData 容器工厂（actor 安全）
│   │   ├── LiveActivityManager.swift  # ActivityKit 封装
│   │   ├── VibeAnalyzer.swift     # Swift actor 异步数据分析
│   │   └── L10n.swift             # 三语言字符串表
│   ├── Intents/
│   │   └── StartVibeSessionIntent.swift  # AppIntents + Siri shortcut
│   └── Views/
│       ├── MainTabView.swift      # 根 TabView（5标签）
│       ├── Onboarding/
│       ├── Dashboard/
│       ├── Session/
│       ├── Stats/
│       ├── Explore/
│       └── Profile/
└── VibeCoderWidget/
    └── VibeCoderWidget.swift      # Widget Extension（灵动岛）
```

---

## 📋 数据说明

所有数据均**存储在本地设备**，不上传任何服务器，完全离线可用：
- `VibeSession`、`Project`、`VibeTag` 存储于 **SwiftData** (SQLite)
- 用户偏好（昵称、主题、语言等）存储于 **UserDefaults** (`@AppStorage`)

---

*VibeCoder v1.0.0 · Built with Vibe Coding 🎸*
