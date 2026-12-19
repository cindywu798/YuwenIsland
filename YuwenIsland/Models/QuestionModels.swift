import Foundation

enum YuwenInputMode: String, Codable, Hashable {
    case multipleChoice
    case trueFalse
}

/// 国风语文可视化图解卡片类型
enum YuwenVisualAid: Codable, Hashable {
    /// 拼音声调图解：展示声母/韵母、声调序号(1-4)与汉字
    case pinyinTone(character: String, pinyinDisplay: String, tone: Int, breakdown: String)
    /// 汉字偏旁构字图解：偏旁 + 声旁/部件 -> 目标字
    case radicalSplit(leftPart: String, rightPart: String, resultChar: String, ruleNote: String)
    /// 古诗红印卷轴图解：诗题、朝代作者、上句、下句
    case poemScroll(title: String, author: String, line1: String, line2: String)
    /// 四方宣纸印章成语图解（含挖空“?”）
    case idiomTiles(chars: [String], originNote: String)
    /// 句脉诊室卡片：高亮展示病句、修辞或关联词例句
    case sentenceClinic(tag: String, sentence: String, highlight: String)
    /// 线装微阅读书页卡片：标题 + 短文内容
    case readingPassage(title: String, body: String)
}

struct YuwenQuestion: Identifiable, Codable, Hashable {
    let id: String
    let grade: GradeLevel
    let topic: UnitTopic
    let badge: String
    let prompt: String
    let speechText: String?
    let inputMode: YuwenInputMode
    let options: [String]
    let correctAnswer: String
    let hint: String
    let explanation: String
    let visualAid: YuwenVisualAid?

    init(
        id: String = UUID().uuidString,
        grade: GradeLevel,
        topic: UnitTopic,
        badge: String,
        prompt: String,
        speechText: String? = nil,
        inputMode: YuwenInputMode = .multipleChoice,
        options: [String],
        correctAnswer: String,
        hint: String,
        explanation: String,
        visualAid: YuwenVisualAid? = nil
    ) {
        self.id = id
        self.grade = grade
        self.topic = topic
        self.badge = badge
        self.prompt = prompt
        self.speechText = speechText
        self.inputMode = inputMode
        self.options = options
        self.correctAnswer = correctAnswer
        self.hint = hint
        self.explanation = explanation
        self.visualAid = visualAid
    }

    func matches(_ candidate: String) -> Bool {
        Self.normalize(candidate) == Self.normalize(correctAnswer)
    }

    static func normalize(_ raw: String) -> String {
        raw.trimmingCharacters(in: .whitespacesAndNewlines)
            .replacingOccurrences(of: " ", with: "")
    }
}

struct WrongQuestionRecord: Identifiable, Codable, Hashable {
    let id: String
    let question: YuwenQuestion
    var wrongAnswer: String
    var createdAt: Date
    var mistakeCount: Int
}

enum QuizSessionMode: Identifiable, Hashable {
    case stage(AdventureStage)
    case speedDrill(GradeLevel)
    case feihualing(keyword: String)
    case mistakeCamp
    case unitPractice(YuwenUnit)

    var id: String {
        switch self {
        case .stage(let stage): return "stage_\(stage.id)"
        case .speedDrill(let grade): return "speed_\(grade.rawValue)"
        case .feihualing(let keyword): return "feihua_\(keyword)"
        case .mistakeCamp: return "mistake_camp"
        case .unitPractice(let unit): return "unit_\(unit.id)"
        }
    }

    var title: String {
        switch self {
        case .stage(let stage): return "\(stage.topic.title) · \(stage.title)"
        case .speedDrill(let grade): return "\(grade.title) · 60秒字词快答"
        case .feihualing(let keyword): return "诗词飞花令 · 「\(keyword)」字令"
        case .mistakeCamp: return "错题消除营"
        case .unitPractice(let unit): return "\(unit.title) · 专项巩固"
        }
    }

    var isTimed: Bool {
        if case .speedDrill = self { return true }
        return false
    }

    var usesHearts: Bool {
        if case .stage = self { return true }
        return false
    }
}
