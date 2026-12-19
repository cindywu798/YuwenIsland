import Foundation

/// 小熊猫「墨墨」的 5 阶国风成长形态
enum PandaStage: Int, CaseIterable, Codable {
    case bambooSprout = 0
    case youngPupil = 1
    case poetryScholar = 2
    case brushTalent = 3
    case grandMaster = 4

    var title: String {
        switch self {
        case .bambooSprout: return "竹芽萌宝"
        case .youngPupil: return "启蒙小童"
        case .poetryScholar: return "吟诗书生"
        case .brushTalent: return "妙笔才子"
        case .grandMaster: return "文墨大儒"
        }
    }

    var requiredXP: Int {
        switch self {
        case .bambooSprout: return 0
        case .youngPupil: return 150
        case .poetryScholar: return 420
        case .brushTalent: return 850
        case .grandMaster: return 1500
        }
    }

    var motto: String {
        switch self {
        case .bambooSprout: return "你好呀！今天一起认识新汉字、读首小诗吧！"
        case .youngPupil: return "一笔一画写工整，积少成多学语文！"
        case .poetryScholar: return "腹有诗书气自华，咱们来对一句飞花令吧！"
        case .brushTalent: return "妙笔生花书锦绣，字字珠玑意悠长！"
        case .grandMaster: return "博古通今文墨香，你是全岛最耀眼的小文宗！"
        }
    }

    var auraHex: UInt {
        switch self {
        case .bambooSprout: return 0xE2F6EA
        case .youngPupil: return 0xFDEBD6
        case .poetryScholar: return 0xE1F1FA
        case .brushTalent: return 0xEFE8FA
        case .grandMaster: return 0xFDE9C4
        }
    }

    static func stage(for xp: Int) -> PandaStage {
        var current: PandaStage = .bambooSprout
        for stage in Self.allCases where xp >= stage.requiredXP {
            current = stage
        }
        return current
    }

    var nextStage: PandaStage? {
        PandaStage(rawValue: rawValue + 1)
    }
}

enum PandaAccessorySlot: String, Codable {
    case head
    case neck
}

enum PandaAccessory: String, CaseIterable, Codable, Identifiable {
    case noneHead
    case roundGlasses
    case bambooHat
    case scholarCrown
    case noneNeck
    case redKnot
    case brushPouch
    case cloudCape

    var id: String { rawValue }

    var slot: PandaAccessorySlot {
        switch self {
        case .noneHead, .roundGlasses, .bambooHat, .scholarCrown: return .head
        case .noneNeck, .redKnot, .brushPouch, .cloudCape: return .neck
        }
    }

    var title: String {
        switch self {
        case .noneHead: return "无头饰"
        case .roundGlasses: return "书生圆眼镜"
        case .bambooHat: return "青竹小斗笠"
        case .scholarCrown: return "状元玉莲冠"
        case .noneNeck: return "无佩饰"
        case .redKnot: return "朱红中国结"
        case .brushPouch: return "青竹毛笔袋"
        case .cloudCape: return "祥云文墨披风"
        }
    }

    var price: Int {
        switch self {
        case .noneHead, .noneNeck, .roundGlasses: return 0
        case .redKnot: return 45
        case .bambooHat: return 75
        case .brushPouch: return 110
        case .cloudCape: return 150
        case .scholarCrown: return 220
        }
    }

    var icon: String {
        switch self {
        case .noneHead, .noneNeck: return "nosign"
        case .roundGlasses: return "eyeglasses"
        case .bambooHat: return "leaf.fill"
        case .scholarCrown: return "crown.fill"
        case .redKnot: return "heart.circle.fill"
        case .brushPouch: return "paintbrush.pointed.fill"
        case .cloudCape: return "cloud.fill"
        }
    }

    var isShopItem: Bool {
        self != .noneHead && self != .noneNeck
    }
}

enum SpeechSpeedPreset: String, CaseIterable, Codable, Identifiable {
    case slow
    case normal
    case brisk

    var id: String { rawValue }

    var title: String {
        switch self {
        case .slow: return "慢速跟读"
        case .normal: return "标准朗读"
        case .brisk: return "流畅听读"
        }
    }

    var avRate: Float {
        switch self {
        case .slow: return 0.38
        case .normal: return 0.47
        case .brisk: return 0.54
        }
    }
}

struct AchievementBadge: Identifiable, Hashable {
    let id: String
    let title: String
    let subtitle: String
    let icon: String
    let colorHex: UInt
    let unlocked: Bool
    let progressText: String
}

struct PlayerProfile: Codable {
    var nickname: String = "小书童"
    var selectedGrade: GradeLevel = .grade1
    var hasCompletedOnboarding: Bool = false

    var xp: Int = 0
    var coins: Int = 60 // 墨宝币
    var hearts: Int = 5
    var lastHeartRefreshDay: String = ""

    var streakDays: Int = 1
    var lastStudyDay: String = ""
    var dailyGoal: Int = 10
    var dailyLog: [String: Int] = [:]

    var stageStars: [String: Int] = [:]
    var totalAnswered: Int = 0
    var totalCorrect: Int = 0
    var bestCombo: Int = 0
    var bestSpeedScore: Int = 0
    var bestFeihualingScore: Int = 0
    var mistakesClearedCount: Int = 0
    var gradeCorrectCounts: [Int: Int] = [:]
    var dimensionCorrectCounts: [String: Int] = [:]

    // 语文特色进度：练字打卡、背诗打卡、报听写掌握
    var practicedCharacters: [String] = []
    var recitedPoemIds: [String] = []
    var dictationMasteredIds: [String] = []
    var speechSpeed: SpeechSpeedPreset = .normal

    // 小熊猫「墨墨」养成
    var petName: String = "墨墨"
    var petMood: Int = 88
    var bambooShootsCount: Int = 3
    var ownedAccessories: [String] = [PandaAccessory.roundGlasses.rawValue]
    var equippedHeadAccessory: String = PandaAccessory.roundGlasses.rawValue
    var equippedNeckAccessory: String = PandaAccessory.noneNeck.rawValue

    var wrongQuestions: [WrongQuestionRecord] = []

    var accuracyRate: Int {
        guard totalAnswered > 0 else { return 100 }
        return Int((Double(totalCorrect) / Double(totalAnswered) * 100.0).rounded())
    }

    var petStage: PandaStage {
        PandaStage.stage(for: xp)
    }

    var headAccessory: PandaAccessory {
        PandaAccessory(rawValue: equippedHeadAccessory) ?? .noneHead
    }

    var neckAccessory: PandaAccessory {
        PandaAccessory(rawValue: equippedNeckAccessory) ?? .noneNeck
    }

    var totalStarsEarned: Int {
        stageStars.values.reduce(0, +)
    }

    var bossStagesCleared: Int {
        stageStars.keys.filter { $0.hasSuffix("_s3") }.count
    }

    func todayCount(dayKey: String) -> Int {
        dailyLog[dayKey] ?? 0
    }

    func dimensionScore(for dimension: LiteracyDimension) -> Int {
        let base = dimensionCorrectCounts[dimension.rawValue] ?? 0
        switch dimension {
        case .pinyinChar:
            return base + practicedCharacters.count * 2 + dictationMasteredIds.count * 2
        case .poetryClassic:
            return base + recitedPoemIds.count * 3
        default:
            return base
        }
    }

    func achievements() -> [AchievementBadge] {
        [
            AchievementBadge(
                id: "first_stage",
                title: "初入文墨岛",
                subtitle: "完成第 1 个语文闯关关卡",
                icon: "flag.fill",
                colorHex: 0x2E9E6B,
                unlocked: !stageStars.isEmpty,
                progressText: "\(min(stageStars.count, 1))/1"
            ),
            AchievementBadge(
                id: "calligraphy_5",
                title: "妙笔小书童",
                subtitle: "在田字格完成 5 个汉字描红打卡",
                icon: "pencil.tip",
                colorHex: 0xE86F3A,
                unlocked: practicedCharacters.count >= 5,
                progressText: "\(min(practicedCharacters.count, 5))/5"
            ),
            AchievementBadge(
                id: "poems_4",
                title: "出口成诗",
                subtitle: "在诗词阁打卡背诵 4 首必背古诗",
                icon: "scroll.fill",
                colorHex: 0xC94A4A,
                unlocked: recitedPoemIds.count >= 4,
                progressText: "\(min(recitedPoemIds.count, 4))/4"
            ),
            AchievementBadge(
                id: "dictation_6",
                title: "听写小能手",
                subtitle: "在语音报听写中掌握 6 个课本词语",
                icon: "ear.and.waveform",
                colorHex: 0x2D8CB8,
                unlocked: dictationMasteredIds.count >= 6,
                progressText: "\(min(dictationMasteredIds.count, 6))/6"
            ),
            AchievementBadge(
                id: "combo_8",
                title: "文思泉涌",
                subtitle: "单局连续答对 8 道语文题",
                icon: "flame.fill",
                colorHex: 0xD48A1E,
                unlocked: bestCombo >= 8,
                progressText: "\(min(bestCombo, 8))/8"
            ),
            AchievementBadge(
                id: "correct_50",
                title: "积微成著",
                subtitle: "累计答对 50 道语文题目",
                icon: "star.fill",
                colorHex: 0xD48A1E,
                unlocked: totalCorrect >= 50,
                progressText: "\(min(totalCorrect, 50))/50"
            ),
            AchievementBadge(
                id: "speed_12",
                title: "字词疾风手",
                subtitle: "60秒字词快答单局答对 12 题",
                icon: "bolt.fill",
                colorHex: 0x2D8CB8,
                unlocked: bestSpeedScore >= 12,
                progressText: "\(min(bestSpeedScore, 12))/12"
            ),
            AchievementBadge(
                id: "feihua_5",
                title: "飞花小诗仙",
                subtitle: "单局飞花令答对 5 句古诗词",
                icon: "seal.fill",
                colorHex: 0xC94A4A,
                unlocked: bestFeihualingScore >= 5,
                progressText: "\(min(bestFeihualingScore, 5))/5"
            ),
            AchievementBadge(
                id: "mistake_5",
                title: "错题终结者",
                subtitle: "在错题消除营消灭 5 道难题",
                icon: "checkmark.shield.fill",
                colorHex: 0x2E9E6B,
                unlocked: mistakesClearedCount >= 5,
                progressText: "\(min(mistakesClearedCount, 5))/5"
            ),
            AchievementBadge(
                id: "boss_3",
                title: "文墨试炼官",
                subtitle: "通过 3 个单元墨宝 Boss 试炼",
                icon: "trophy.fill",
                colorHex: 0x7D5BA6,
                unlocked: bossStagesCleared >= 3,
                progressText: "\(min(bossStagesCleared, 3))/3"
            ),
            AchievementBadge(
                id: "panda_scholar",
                title: "吟诗书生",
                subtitle: "陪伴小熊猫墨墨进化至吟诗书生",
                icon: "sparkles",
                colorHex: 0x7D5BA6,
                unlocked: petStage.rawValue >= PandaStage.poetryScholar.rawValue,
                progressText: "Lv.\(petStage.rawValue + 1)/3"
            ),
            AchievementBadge(
                id: "fashion_panda",
                title: "国风雅士",
                subtitle: "为墨墨收集 3 件以上国风装扮",
                icon: "tshirt.fill",
                colorHex: 0xE86F3A,
                unlocked: ownedAccessories.count >= 3,
                progressText: "\(min(ownedAccessories.count, 3))/3"
            )
        ]
    }
}
