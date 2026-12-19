import Foundation

/// 统一语文出题与飞花令调度引擎
enum QuestionGenerator {

    /// 诗词飞花令可选关键字
    static let feihualingKeywords: [String] = ["春", "月", "花", "山", "水", "风"]

    /// 按单元生成关卡题目（自动打乱选项顺序并去重）
    static func generateStageQuestions(topic: UnitTopic, tier: Int, count: Int) -> [YuwenQuestion] {
        var pool = questions(for: topic)
        if tier == 3 {
            // 单元 Boss 试炼：混入同年级其他单元的 2 道综合挑战题，更有大考感
            let siblingTopics = UnitTopic.allCases.filter { $0.grade == topic.grade && $0 != topic }
            let bonus = siblingTopics.flatMap { questions(for: $0) }.shuffled().prefix(2)
            pool.append(contentsOf: bonus)
        }
        let picked = Array(pool.shuffled().prefix(count))
        return picked.map { withShuffledOptions($0) }
    }

    /// 60 秒字词快答：按指定年级抽取全年级精华题目
    static func generateSpeedQuestion(for grade: GradeLevel, excludingPrompts: Set<String> = []) -> YuwenQuestion {
        let topics = UnitTopic.allCases.filter { $0.grade == grade }
        let all = topics.flatMap { questions(for: $0) }
        let fresh = all.filter { !excludingPrompts.contains($0.prompt) }
        let chosen = (fresh.isEmpty ? all : fresh).randomElement() ?? all[0]
        return withShuffledOptions(chosen)
    }

    /// 诗词飞花令专题挑战：围绕指定关键字生成 6 道古诗对句/鉴赏题
    static func generateFeihualingQuestions(keyword: String) -> [YuwenQuestion] {
        let bank = feihualingPool(for: keyword)
        return bank.shuffled().map { withShuffledOptions($0) }
    }

    static func questions(for topic: UnitTopic) -> [YuwenQuestion] {
        if topic.grade.rawValue <= 3 {
            return QuestionBankLower.questions(for: topic)
        } else {
            return QuestionBankUpper.questions(for: topic)
        }
    }

    private static func withShuffledOptions(_ q: YuwenQuestion) -> YuwenQuestion {
        let shuffledOptions: [String]
        if q.inputMode == .trueFalse {
            shuffledOptions = q.options
        } else {
            shuffledOptions = q.options.shuffled()
        }
        return YuwenQuestion(
            id: UUID().uuidString,
            grade: q.grade,
            topic: q.topic,
            badge: q.badge,
            prompt: q.prompt,
            speechText: q.speechText,
            inputMode: q.inputMode,
            options: shuffledOptions,
            correctAnswer: q.correctAnswer,
            hint: q.hint,
            explanation: q.explanation,
            visualAid: q.visualAid
        )
    }

    // MARK: - 诗词飞花令动态诗句库

    private static func feihualingPool(for keyword: String) -> [YuwenQuestion] {
        let matchingPoems = YuwenContentCatalog.poems.filter { poem in
            poem.lines.contains { $0.text.contains(keyword) }
        }

        var generated: [YuwenQuestion] = []
        let allLineTexts = YuwenContentCatalog.poems.flatMap { $0.lines.map { $0.text } }

        for poem in matchingPoems {
            guard let targetIdx = poem.lines.firstIndex(where: { $0.text.contains(keyword) }) else { continue }
            let targetLine = poem.lines[targetIdx].text
            let pairIdx = targetIdx % 2 == 0 ? min(targetIdx + 1, poem.lines.count - 1) : max(targetIdx - 1, 0)
            let pairLine = poem.lines[pairIdx].text

            let distractors = allLineTexts
                .filter { $0 != targetLine && $0 != pairLine && !$0.contains(keyword) }
                .shuffled()
                .prefix(3)

            guard distractors.count == 3 else { continue }
            let isFirst = targetIdx % 2 == 0
            let prompt = isFirst
                ? "飞花令「\(keyword)」字令：与下句“\(pairLine)”配对、且含有“\(keyword)”字的名句是？"
                : "飞花令「\(keyword)」字令：紧接上句“\(pairLine)”、且含有“\(keyword)”字的名句是？"

            let line1Display = isFirst ? "（含「\(keyword)」字名句）" : pairLine
            let line2Display = isFirst ? pairLine : "（含「\(keyword)」字名句）"

            generated.append(YuwenQuestion(
                grade: poem.grade,
                topic: .g6PoetryFeihua,
                badge: "飞花令 · 「\(keyword)」",
                prompt: prompt,
                speechText: "飞花令\(keyword)字令，\(pairLine)",
                options: [targetLine] + Array(distractors),
                correctAnswer: targetLine,
                hint: "这句诗出自\(poem.dynasty)代诗人\(poem.author)的《\(poem.title)》！",
                explanation: "出自\(poem.dynasty)·\(poem.author)《\(poem.title)》：\(poem.translation)",
                visualAid: .poemScroll(
                    title: poem.title,
                    author: "\(poem.dynasty) · \(poem.author)",
                    line1: line1Display,
                    line2: line2Display
                )
            ))
        }

        // 如果某关键字匹配不足 5 题，补充经典跨诗飞花令辨析题
        let extras = extraFeihuaQuestions(for: keyword)
        for item in extras where generated.count < 6 {
            generated.append(item)
        }
        return Array(generated.prefix(6))
    }

    private static func extraFeihuaQuestions(for keyword: String) -> [YuwenQuestion] {
        [
            YuwenQuestion(
                grade: .grade4, topic: .g6PoetryFeihua, badge: "飞花令 · 「\(keyword)」",
                prompt: "下列四句千古名句中，真正含有飞花令关键字“\(keyword)”的是哪一句？",
                speechText: "找出含有\(keyword)字的古诗名句",
                options: [
                    sampleLine(containing: keyword),
                    sampleDistractor(excluding: keyword, index: 0),
                    sampleDistractor(excluding: keyword, index: 1),
                    sampleDistractor(excluding: keyword, index: 2)
                ],
                correctAnswer: sampleLine(containing: keyword),
                hint: "仔细默读四个选项，找出准确包含“\(keyword)”字的那一句！",
                explanation: "“\(sampleLine(containing: keyword))”精准扣合「\(keyword)」字飞花令。",
                visualAid: .idiomTiles(chars: ["飞", "花", "「\(keyword)」", "令"], originNote: "小学必背古诗飞花令")
            )
        ]
    }

    private static func sampleLine(containing keyword: String) -> String {
        switch keyword {
        case "春": return "不知细叶谁裁出，二月春风似剪刀。"
        case "月": return "小时不识月，呼作白玉盘。"
        case "花": return "接天莲叶无穷碧，映日荷花别样红。"
        case "山": return "两岸青山相对出，孤帆一片日边来。"
        case "水": return "桃花潭水深千尺，不及汪伦送我情。"
        case "风": return "解落三秋叶，能开二月花。"
        default: return "春眠不觉晓，处处闻啼鸟。"
        }
    }

    private static func sampleDistractor(excluding keyword: String, index: Int) -> String {
        let candidates = [
            "谁知盘中餐，粒粒皆辛苦。",
            "千锤万凿出深山，烈火焚烧若等闲。",
            "死去元知万事空，但悲不见九州同。",
            "鹅，鹅，鹅，曲项向天歌。",
            "欲穷千里目，更上一层楼。"
        ].filter { !$0.contains(keyword) }
        return candidates[index % candidates.count]
    }
}
