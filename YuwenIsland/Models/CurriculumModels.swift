import Foundation

/// 小学 1–6 年级统编版语文课程体系（对接 2022 义务教育语文新课标）
enum GradeLevel: Int, CaseIterable, Codable, Identifiable, Hashable {
    case grade1 = 1
    case grade2 = 2
    case grade3 = 3
    case grade4 = 4
    case grade5 = 5
    case grade6 = 6

    var id: Int { rawValue }

    var title: String {
        switch self {
        case .grade1: return "一年级"
        case .grade2: return "二年级"
        case .grade3: return "三年级"
        case .grade4: return "四年级"
        case .grade5: return "五年级"
        case .grade6: return "六年级"
        }
    }

    var shortTitle: String {
        "\(rawValue)年级"
    }

    var islandName: String {
        switch self {
        case .grade1: return "竹韵拼音岛"
        case .grade2: return "杏花识字岛"
        case .grade3: return "青瓷成语岛"
        case .grade4: return "琥珀诗画岛"
        case .grade5: return "紫藤词林岛"
        case .grade6: return "丹青文宗岛"
        }
    }

    var summary: String {
        switch self {
        case .grade1: return "拼音声调 · 象形识字 · 量词童诗"
        case .grade2: return "偏旁构字 · 形近同音 · 多音入门"
        case .grade3: return "寓言成语 · 近反叠词 · 比喻拟人"
        case .grade4: return "修改病句 · 关联衔接 · 边塞山水"
        case .grade5: return "高阶多音 · 四大名著 · 小古文"
        case .grade6: return "易错辨析 · 诗词飞花 · 思辨阅读"
        }
    }

    var symbolName: String {
        switch self {
        case .grade1: return "leaf.fill"
        case .grade2: return "camera.macro"
        case .grade3: return "paintpalette.fill"
        case .grade4: return "mountain.2.fill"
        case .grade5: return "book.closed.fill"
        case .grade6: return "seal.fill"
        }
    }

    /// 清新国风主题主色（竹青、朱砂杏、青瓷蓝、琉璃琥珀、紫藤烟霞、丹朱赤金）
    var primaryHex: UInt {
        switch self {
        case .grade1: return 0x2E9E6B
        case .grade2: return 0xE86F3A
        case .grade3: return 0x2D8CB8
        case .grade4: return 0xD48A1E
        case .grade5: return 0x7D5BA6
        case .grade6: return 0xC94A4A
        }
    }

    var deepHex: UInt {
        switch self {
        case .grade1: return 0x1F754E
        case .grade2: return 0xBE4D1E
        case .grade3: return 0x1D668A
        case .grade4: return 0xA4650E
        case .grade5: return 0x5B3D82
        case .grade6: return 0x992E2E
        }
    }

    var softBgHex: UInt {
        switch self {
        case .grade1: return 0xEAF7F0
        case .grade2: return 0xFFF1E8
        case .grade3: return 0xE8F5FB
        case .grade4: return 0xFDF4E3
        case .grade5: return 0xF3EEF9
        case .grade6: return 0xFDECEC
        }
    }

    var units: [YuwenUnit] {
        CurriculumCatalog.units(for: self)
    }

    var allStages: [AdventureStage] {
        units.flatMap { $0.stages }
    }
}

/// 语文核心素养维度（用于成长档案可视化）
enum LiteracyDimension: String, CaseIterable, Codable, Identifiable, Hashable {
    case pinyinChar   // 识字与拼音
    case idiomWord    // 词语与成语
    case grammar      // 句式与修辞
    case poetryClassic // 古诗与文言
    case reading      // 阅读与百科

    var id: String { rawValue }

    var title: String {
        switch self {
        case .pinyinChar: return "识字拼音"
        case .idiomWord: return "词语成语"
        case .grammar: return "句式修辞"
        case .poetryClassic: return "诗词古文"
        case .reading: return "阅读思辨"
        }
    }

    var icon: String {
        switch self {
        case .pinyinChar: return "character.textbox"
        case .idiomWord: return "text.book.closed.fill"
        case .grammar: return "pencil.and.outline"
        case .poetryClassic: return "scroll.fill"
        case .reading: return "eyeglasses"
        }
    }

    var colorHex: UInt {
        switch self {
        case .pinyinChar: return 0x2E9E6B
        case .idiomWord: return 0xE86F3A
        case .grammar: return 0x2D8CB8
        case .poetryClassic: return 0xC94A4A
        case .reading: return 0x7D5BA6
        }
    }
}

/// 24 个统编版小学语文核心知识单元
enum UnitTopic: String, CaseIterable, Codable, Hashable {
    // 一年级（竹韵拼音岛）
    case g1PinyinMagic
    case g1PictographStroke
    case g1WordTreasure
    case g1ChildPoetry

    // 二年级（杏花识字岛）
    case g2RadicalWorkshop
    case g2SimilarChars
    case g2PolyphoneMaze
    case g2VerseSentence

    // 三年级（青瓷成语岛）
    case g3FableIdioms
    case g3SynonymAntonym
    case g3RhetoricIntro
    case g3PoemReading

    // 四年级（琥珀诗画岛）
    case g4SentenceClinic
    case g4ConjunctionBridge
    case g4LandscapePoetry
    case g4ScienceReading

    // 五年级（紫藤词林岛）
    case g5PolyphonePro
    case g5FourClassics
    case g5ClassicalChinese
    case g5DeepReading

    // 六年级（丹青文宗岛）
    case g6ConfusableMaster
    case g6GrammarRhetoric
    case g6PoetryFeihua
    case g6WisdomClassic

    var grade: GradeLevel {
        switch self {
        case .g1PinyinMagic, .g1PictographStroke, .g1WordTreasure, .g1ChildPoetry:
            return .grade1
        case .g2RadicalWorkshop, .g2SimilarChars, .g2PolyphoneMaze, .g2VerseSentence:
            return .grade2
        case .g3FableIdioms, .g3SynonymAntonym, .g3RhetoricIntro, .g3PoemReading:
            return .grade3
        case .g4SentenceClinic, .g4ConjunctionBridge, .g4LandscapePoetry, .g4ScienceReading:
            return .grade4
        case .g5PolyphonePro, .g5FourClassics, .g5ClassicalChinese, .g5DeepReading:
            return .grade5
        case .g6ConfusableMaster, .g6GrammarRhetoric, .g6PoetryFeihua, .g6WisdomClassic:
            return .grade6
        }
    }

    var dimension: LiteracyDimension {
        switch self {
        case .g1PinyinMagic, .g1PictographStroke, .g2RadicalWorkshop, .g2SimilarChars, .g2PolyphoneMaze, .g5PolyphonePro, .g6ConfusableMaster:
            return .pinyinChar
        case .g1WordTreasure, .g3FableIdioms, .g3SynonymAntonym:
            return .idiomWord
        case .g3RhetoricIntro, .g4SentenceClinic, .g4ConjunctionBridge, .g6GrammarRhetoric:
            return .grammar
        case .g1ChildPoetry, .g2VerseSentence, .g4LandscapePoetry, .g5ClassicalChinese, .g6PoetryFeihua:
            return .poetryClassic
        case .g3PoemReading, .g4ScienceReading, .g5FourClassics, .g5DeepReading, .g6WisdomClassic:
            return .reading
        }
    }

    var title: String {
        switch self {
        case .g1PinyinMagic: return "拼音魔法屋"
        case .g1PictographStroke: return "象形识字林"
        case .g1WordTreasure: return "词语百宝箱"
        case .g1ChildPoetry: return "童诗小吟唱"

        case .g2RadicalWorkshop: return "偏旁拼字坊"
        case .g2SimilarChars: return "形近同音辨"
        case .g2PolyphoneMaze: return "多音字迷宫"
        case .g2VerseSentence: return "古诗妙语园"

        case .g3FableIdioms: return "寓言成语馆"
        case .g3SynonymAntonym: return "近反叠词林"
        case .g3RhetoricIntro: return "修辞小画家"
        case .g3PoemReading: return "秋韵微阅读"

        case .g4SentenceClinic: return "病句小医生"
        case .g4ConjunctionBridge: return "关联词桥梁"
        case .g4LandscapePoetry: return "边塞山水诗"
        case .g4ScienceReading: return "科普微阅读"

        case .g5PolyphonePro: return "多音字探秘"
        case .g5FourClassics: return "四大名著阁"
        case .g5ClassicalChinese: return "小古文启蒙"
        case .g5DeepReading: return "精读赏析苑"

        case .g6ConfusableMaster: return "易错字词斩"
        case .g6GrammarRhetoric: return "句式修辞巅"
        case .g6PoetryFeihua: return "诗词飞花阁"
        case .g6WisdomClassic: return "文言思辨殿"
        }
    }

    var subtitle: String {
        switch self {
        case .g1PinyinMagic: return "声母韵母 · 整体认读与标调"
        case .g1PictographStroke: return "字源象形 · 笔画笔顺与结构"
        case .g1WordTreasure: return "量词搭配 · 反义词与叠词"
        case .g1ChildPoetry: return "启蒙必背诗 · 标点与句子"

        case .g2RadicalWorkshop: return "形声偏旁 · 汉字表义规律"
        case .g2SimilarChars: return "青清晴情 · 常见同音辨析"
        case .g2PolyphoneMaze: return "一字多音 · 语境巧判断"
        case .g2VerseSentence: return "登高望远 · 名句与连词"

        case .g3FableIdioms: return "守株待兔 · 寓言成语故事"
        case .g3SynonymAntonym: return "ABB/AABB · 精准词汇积累"
        case .g3RhetoricIntro: return "比喻拟人 · 排比生动表达"
        case .g3PoemReading: return "诗意秋光 · 三年级微阅读"

        case .g4SentenceClinic: return "成分残缺 · 语义重复诊疗"
        case .g4ConjunctionBridge: return "因果转折 · 递进条件衔接"
        case .g4LandscapePoetry: return "豪情边塞 · 山水田园古诗"
        case .g4ScienceReading: return "说明方法 · 缩句与科普读"

        case .g5PolyphonePro: return "高频难点 · 高年级多音字"
        case .g5FourClassics: return "西游三国 · 水浒红楼常识"
        case .g5ClassicalChinese: return "实词释义 · 自相矛盾杨氏子"
        case .g5DeepReading: return "爱国名篇 · 情感与描写赏析"

        case .g6ConfusableMaster: return "火眼金睛 · 易错成语字形"
        case .g6GrammarRhetoric: return "反问转述 · 综合修辞病句"
        case .g6PoetryFeihua: return "月花风雪 · 飞花名句大考"
        case .g6WisdomClassic: return "伯牙学弈 · 小升初思辨读"
        }
    }

    var icon: String {
        switch self {
        case .g1PinyinMagic: return "waveform.circle.fill"
        case .g1PictographStroke: return "scribble.variable"
        case .g1WordTreasure: return "shippingbox.fill"
        case .g1ChildPoetry: return "music.note.list"

        case .g2RadicalWorkshop: return "puzzlepiece.extension.fill"
        case .g2SimilarChars: return "eye.circle.fill"
        case .g2PolyphoneMaze: return "speaker.wave.2.circle.fill"
        case .g2VerseSentence: return "sparkles"

        case .g3FableIdioms: return "hare.fill"
        case .g3SynonymAntonym: return "arrow.left.arrow.right.circle.fill"
        case .g3RhetoricIntro: return "paintbrush.pointed.fill"
        case .g3PoemReading: return "book.fill"

        case .g4SentenceClinic: return "stethoscope.circle.fill"
        case .g4ConjunctionBridge: return "link.circle.fill"
        case .g4LandscapePoetry: return "mountain.2.circle.fill"
        case .g4ScienceReading: return "magnifyingglass.circle.fill"

        case .g5PolyphonePro: return "tuningfork"
        case .g5FourClassics: return "books.vertical.fill"
        case .g5ClassicalChinese: return "scroll.fill"
        case .g5DeepReading: return "doc.text.magnifyingglass"

        case .g6ConfusableMaster: return "checkmark.seal.fill"
        case .g6GrammarRhetoric: return "wand.and.stars"
        case .g6PoetryFeihua: return "seal.fill"
        case .g6WisdomClassic: return "crown.fill"
        }
    }
}

struct YuwenUnit: Identifiable, Hashable {
    let id: String
    let topic: UnitTopic
    let grade: GradeLevel
    let order: Int
    let title: String
    let subtitle: String
    let icon: String
    let stages: [AdventureStage]
}

struct AdventureStage: Identifiable, Hashable {
    let id: String
    let unitId: String
    let topic: UnitTopic
    let grade: GradeLevel
    let tier: Int // 1 = 启蒙初探, 2 = 进阶闯关, 3 = 墨宝试炼 Boss
    let title: String
    let subtitle: String
    let questionCount: Int
    let rewardCoins: Int
    let rewardXP: Int

    var isBoss: Bool { tier == 3 }
}

enum CurriculumCatalog {
    static let allUnits: [YuwenUnit] = {
        var result: [YuwenUnit] = []
        for grade in GradeLevel.allCases {
            let topics = UnitTopic.allCases.filter { $0.grade == grade }
            for (index, topic) in topics.enumerated() {
                let unitId = topic.rawValue
                let stages: [AdventureStage] = [
                    AdventureStage(
                        id: "\(unitId)_s1",
                        unitId: unitId,
                        topic: topic,
                        grade: grade,
                        tier: 1,
                        title: "启蒙初探",
                        subtitle: "轻松上手 · 5 题",
                        questionCount: 5,
                        rewardCoins: 20,
                        rewardXP: 30
                    ),
                    AdventureStage(
                        id: "\(unitId)_s2",
                        unitId: unitId,
                        topic: topic,
                        grade: grade,
                        tier: 2,
                        title: "进阶闯关",
                        subtitle: "积累提速 · 6 题",
                        questionCount: 6,
                        rewardCoins: 30,
                        rewardXP: 45
                    ),
                    AdventureStage(
                        id: "\(unitId)_s3",
                        unitId: unitId,
                        topic: topic,
                        grade: grade,
                        tier: 3,
                        title: "墨宝试炼",
                        subtitle: "单元大考 · 8 题",
                        questionCount: 8,
                        rewardCoins: 50,
                        rewardXP: 75
                    )
                ]
                result.append(YuwenUnit(
                    id: unitId,
                    topic: topic,
                    grade: grade,
                    order: index + 1,
                    title: topic.title,
                    subtitle: topic.subtitle,
                    icon: topic.icon,
                    stages: stages
                ))
            }
        }
        return result
    }()

    static func units(for grade: GradeLevel) -> [YuwenUnit] {
        allUnits.filter { $0.grade == grade }
    }

    static func stage(by id: String) -> AdventureStage? {
        for unit in allUnits {
            if let match = unit.stages.first(where: { $0.id == id }) {
                return match
            }
        }
        return nil
    }
}
