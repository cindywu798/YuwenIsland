import SwiftUI

enum PoemDictationSection: String, CaseIterable, Identifiable {
    case poems = "必背古诗"
    case dictation = "语音听写"
    case arena = "飞花快答"
    case mistakes = "错题营"

    var id: String { rawValue }
}

/// 诗听乐园：必背古诗词朗读背诵 + 语音报听写（含手写听写纸） + 飞花令 & 60秒快答 + 错题消除营
struct PoemDictationTabView: View {
    @EnvironmentObject private var store: AppStore
    @ObservedObject private var speech = SpeechManager.shared
    let onStartSession: (QuizSessionMode) -> Void

    @State private var section: PoemDictationSection = .poems
    @State private var selectedGrade: GradeLevel = .grade1

    // 古诗词状态
    @State private var selectedPoemId: String = "p_g1_1"
    @State private var hideReciteMode: Bool = false
    @State private var revealedLineIndices: Set<Int> = []
    @State private var showTranslation: Bool = true
    @State private var poemToast: String? = nil

    // 语音报听写状态
    @State private var dictationIndex: Int = 0
    @State private var dictationShowAnswer: Bool = false
    @State private var dictationStrokes: [CalligraphyStroke] = []
    @State private var dictationActiveStroke: CalligraphyStroke? = nil
    @State private var dictationFeedback: String? = nil

    private var gradePoems: [PoemEntry] {
        YuwenContentCatalog.poems(for: selectedGrade)
    }

    private var currentPoem: PoemEntry {
        gradePoems.first(where: { $0.id == selectedPoemId }) ?? gradePoems[0]
    }

    private var gradeDictationWords: [DictationWord] {
        YuwenContentCatalog.dictationWords(for: selectedGrade)
    }

    private var currentDictation: DictationWord {
        let words = gradeDictationWords
        return words[min(dictationIndex, max(0, words.count - 1))]
    }

    var body: some View {
        NavigationStack {
            ZStack {
                PaperBackgroundView(accentHex: selectedGrade.primaryHex)

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 14) {
                        topHeader
                        sectionTabs
                        if section != .mistakes {
                            gradeStrip
                        }

                        switch section {
                        case .poems:
                            poemsSectionView
                        case .dictation:
                            dictationSectionView
                        case .arena:
                            arenaSectionView
                        case .mistakes:
                            mistakeCampSectionView
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 10)
                    .padding(.bottom, 28)
                    .frame(maxWidth: 660)
                    .frame(maxWidth: .infinity)
                }
            }
            .navigationBarHidden(true)
            .onAppear {
                selectedGrade = store.profile.selectedGrade
                if let first = YuwenContentCatalog.poems(for: selectedGrade).first {
                    selectedPoemId = first.id
                }
            }
            .onDisappear {
                speech.stop()
            }
        }
    }

    // MARK: - 顶部标题与分段切换

    private var topHeader: some View {
        HStack {
            VStack(alignment: .leading, spacing: 3) {
                Text("诗听乐园")
                    .font(.system(size: 24, weight: .heavy, design: .serif))
                    .foregroundColor(YuwenTheme.inkPrimary)
                Text("诵必背古诗 · 听课本报听写 · 对飞花令消错题")
                    .font(.system(size: 12, weight: .medium, design: .rounded))
                    .foregroundColor(YuwenTheme.inkSecondary)
            }
            Spacer()
            if speech.isSpeaking {
                Button {
                    speech.stop()
                } label: {
                    HStack(spacing: 4) {
                        Image(systemName: "stop.circle.fill")
                        Text("停止朗读")
                    }
                    .font(.system(size: 12, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(Capsule().fill(YuwenTheme.vermilion))
                }
                .buttonStyle(.plain)
            }
        }
    }

    private var sectionTabs: some View {
        HStack(spacing: 6) {
            ForEach(PoemDictationSection.allCases) { tab in
                let active = section == tab
                Button {
                    SoundManager.shared.playTap()
                    HapticsManager.shared.tap()
                    speech.stop()
                    withAnimation(.easeInOut(duration: 0.2)) {
                        section = tab
                    }
                } label: {
                    HStack(spacing: 3) {
                        Text(tab.rawValue)
                            .font(.system(size: 13, weight: .bold, design: .rounded))
                        if tab == .mistakes && !store.profile.wrongQuestions.isEmpty {
                            Text("\(store.profile.wrongQuestions.count)")
                                .font(.system(size: 10, weight: .heavy, design: .rounded))
                                .foregroundColor(active ? YuwenTheme.vermilion : .white)
                                .padding(.horizontal, 5)
                                .padding(.vertical, 1)
                                .background(Capsule().fill(active ? Color.white : YuwenTheme.vermilion))
                        }
                    }
                    .foregroundColor(active ? .white : YuwenTheme.inkPrimary)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 9)
                    .background(
                        RoundedRectangle(cornerRadius: 13, style: .continuous)
                            .fill(active ? Color(hex: selectedGrade.primaryHex) : Color.white)
                            .overlay(
                                RoundedRectangle(cornerRadius: 13, style: .continuous)
                                    .stroke(active ? Color(hex: selectedGrade.deepHex) : YuwenTheme.border, lineWidth: 1.2)
                            )
                    )
                }
                .buttonStyle(.plain)
            }
        }
    }

    private var gradeStrip: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(GradeLevel.allCases) { grade in
                    let active = grade == selectedGrade
                    Button {
                        SoundManager.shared.playTap()
                        speech.stop()
                        selectedGrade = grade
                        if let first = YuwenContentCatalog.poems(for: grade).first {
                            selectedPoemId = first.id
                        }
                        dictationIndex = 0
                        resetDictationCard()
                        revealedLineIndices.removeAll()
                    } label: {
                        Text(grade.title)
                            .font(.system(size: 13, weight: .bold, design: .rounded))
                            .foregroundColor(active ? .white : YuwenTheme.inkPrimary)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(
                                Capsule()
                                    .fill(active ? Color(hex: grade.primaryHex) : Color.white)
                                    .overlay(Capsule().stroke(YuwenTheme.border, lineWidth: 1.2))
                            )
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }

    // MARK: - 模块 1：必背古诗词阁

    private var poemsSectionView: some View {
        let poem = currentPoem
        let isRecited = store.profile.recitedPoemIds.contains(poem.id)
        let isReadingThis = speech.activePoemId == poem.id && speech.isSpeaking

        return VStack(spacing: 14) {
            // 当前年级 4 首必背古诗选择器
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(gradePoems) { item in
                        let selected = item.id == poem.id
                        let recited = store.profile.recitedPoemIds.contains(item.id)
                        Button {
                            SoundManager.shared.playTap()
                            speech.stop()
                            selectedPoemId = item.id
                            revealedLineIndices.removeAll()
                            poemToast = nil
                        } label: {
                            HStack(spacing: 5) {
                                if recited {
                                    Image(systemName: "checkmark.seal.fill")
                                        .font(.system(size: 12))
                                        .foregroundColor(selected ? YuwenTheme.gold : YuwenTheme.bamboo)
                                }
                                Text(item.title)
                                    .font(.system(size: 14, weight: .bold, design: .serif))
                            }
                            .foregroundColor(selected ? .white : YuwenTheme.inkPrimary)
                            .padding(.horizontal, 13)
                            .padding(.vertical, 8)
                            .background(
                                RoundedRectangle(cornerRadius: 14, style: .continuous)
                                    .fill(selected ? YuwenTheme.vermilion : Color.white)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                                            .stroke(selected ? YuwenTheme.vermilionDeep : YuwenTheme.border, lineWidth: 1.3)
                                    )
                            )
                        }
                        .buttonStyle(.plain)
                    }
                }
            }

            // 古风宣纸诗词卷轴卡片
            VStack(spacing: 14) {
                HStack {
                    SealTagView(text: poem.themeTag, color: YuwenTheme.vermilion)
                    Spacer()
                    Button {
                        SoundManager.shared.playTap()
                        hideReciteMode.toggle()
                        revealedLineIndices.removeAll()
                    } label: {
                        HStack(spacing: 4) {
                            Image(systemName: hideReciteMode ? "eye.fill" : "eye.slash.fill")
                            Text(hideReciteMode ? "显示全文" : "遮字背诵")
                        }
                        .font(.system(size: 12, weight: .bold, design: .rounded))
                        .foregroundColor(YuwenTheme.celadonDeep)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 5)
                        .background(Capsule().fill(YuwenTheme.celadon.opacity(0.14)))
                    }
                    .buttonStyle(.plain)
                }

                VStack(spacing: 4) {
                    Text(poem.title)
                        .font(.system(size: 24, weight: .heavy, design: .serif))
                        .foregroundColor(YuwenTheme.inkPrimary)
                    Text("【\(poem.dynasty)】\(poem.author)")
                        .font(.system(size: 14, weight: .semibold, design: .serif))
                        .foregroundColor(YuwenTheme.inkSecondary)
                }

                // 逐句带拼音展示 + 朗读同步高亮 + 遮字点按揭示
                VStack(spacing: 10) {
                    ForEach(Array(poem.lines.enumerated()), id: \.offset) { idx, line in
                        let isHighlighted = isReadingThis && speech.activePoemLineIndex == idx
                        let isMasked = hideReciteMode && !revealedLineIndices.contains(idx)
                        let displayText = isMasked
                            ? line.text.replacingOccurrences(of: line.maskPart, with: String(repeating: "□", count: max(2, line.maskPart.count)))
                            : line.text

                        Button {
                            if hideReciteMode {
                                SoundManager.shared.playTap()
                                if revealedLineIndices.contains(idx) {
                                    revealedLineIndices.remove(idx)
                                } else {
                                    revealedLineIndices.insert(idx)
                                }
                            } else {
                                speech.speak(line.text, speed: store.profile.speechSpeed)
                            }
                        } label: {
                            VStack(spacing: 3) {
                                if !isMasked {
                                    Text(line.pinyin)
                                        .font(.system(size: 12, weight: .medium, design: .rounded))
                                        .foregroundColor(isHighlighted ? YuwenTheme.vermilion : YuwenTheme.inkSecondary)
                                }
                                Text(displayText)
                                    .font(.system(size: 22, weight: .bold, design: .serif))
                                    .foregroundColor(isHighlighted ? YuwenTheme.vermilion : YuwenTheme.inkPrimary)
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 8)
                            .padding(.horizontal, 10)
                            .background(
                                RoundedRectangle(cornerRadius: 14, style: .continuous)
                                    .fill(isHighlighted ? YuwenTheme.vermilion.opacity(0.10) : YuwenTheme.paperCanvas.opacity(0.75))
                            )
                        }
                        .buttonStyle(.plain)
                    }
                }

                if hideReciteMode {
                    Text("点击任意诗句即可翻开核对答案哦！")
                        .font(.system(size: 12, weight: .medium, design: .rounded))
                        .foregroundColor(YuwenTheme.inkSecondary)
                }

                // 朗读与打卡操作栏
                HStack(spacing: 10) {
                    Button {
                        SoundManager.shared.playTap()
                        if isReadingThis {
                            speech.stop()
                        } else {
                            speech.speakPoem(poem, speed: store.profile.speechSpeed)
                        }
                    } label: {
                        HStack(spacing: 6) {
                            Image(systemName: isReadingThis ? "stop.fill" : "speaker.wave.3.fill")
                            Text(isReadingThis ? "停止朗诵" : "全诗范读")
                        }
                        .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(ChunkySealButtonStyle(
                        fill: YuwenTheme.celadon,
                        shadow: YuwenTheme.celadonDeep
                    ))

                    Button {
                        let res = store.recordPoemRecited(poemId: poem.id)
                        SoundManager.shared.playVictory()
                        HapticsManager.shared.success()
                        withAnimation {
                            poemToast = isRecited
                                ? "温故知新！墨宝 +\(res.coins)"
                                : "背诵打卡成功！墨宝 +\(res.coins) · 经验 +\(res.xp)"
                        }
                        DispatchQueue.main.asyncAfter(deadline: .now() + 2.2) {
                            withAnimation { poemToast = nil }
                        }
                    } label: {
                        HStack(spacing: 6) {
                            Image(systemName: isRecited ? "checkmark.seal.fill" : "seal.fill")
                            Text(isRecited ? "已背诵·再打卡" : "背会啦·打卡")
                        }
                        .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(ChunkySealButtonStyle(
                        fill: YuwenTheme.vermilion,
                        shadow: YuwenTheme.vermilionDeep
                    ))
                }

                if let toast = poemToast {
                    Text(toast)
                        .font(.system(size: 13, weight: .bold, design: .rounded))
                        .foregroundColor(YuwenTheme.bambooDeep)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(Capsule().fill(YuwenTheme.bamboo.opacity(0.14)))
                }
            }
            .paperCard(cornerRadius: 24, padding: 16)

            // 白话诗意与赏析卡片
            VStack(alignment: .leading, spacing: 10) {
                Button {
                    withAnimation { showTranslation.toggle() }
                } label: {
                    HStack {
                        Label("诗意译文与名句赏析", systemImage: "book.closed.fill")
                            .font(.system(size: 15, weight: .bold, design: .rounded))
                            .foregroundColor(YuwenTheme.inkPrimary)
                        Spacer()
                        Image(systemName: showTranslation ? "chevron.up" : "chevron.down")
                            .foregroundColor(YuwenTheme.inkSecondary)
                    }
                }
                .buttonStyle(.plain)

                if showTranslation {
                    Text("【诗意】\(poem.translation)")
                        .font(.system(size: 14, weight: .medium, design: .rounded))
                        .foregroundColor(YuwenTheme.inkPrimary)
                        .lineSpacing(4)
                    Text("【赏析】\(poem.appreciation)")
                        .font(.system(size: 13, weight: .medium, design: .rounded))
                        .foregroundColor(YuwenTheme.inkSecondary)
                        .lineSpacing(4)
                }
            }
            .paperCard(cornerRadius: 20, padding: 15)
        }
    }

    // MARK: - 模块 2：语音报听写（真实模拟家长/老师听写 + 手写听写纸）

    private var dictationSectionView: some View {
        let item = currentDictation
        let words = gradeDictationWords
        let mastered = store.profile.dictationMasteredIds.contains(item.id)

        return VStack(spacing: 14) {
            VStack(spacing: 12) {
                HStack {
                    SealTagView(text: "\(selectedGrade.title)报听写 · 第 \(dictationIndex + 1)/\(words.count) 词", color: YuwenTheme.celadon)
                    Spacer()
                    if mastered {
                        Label("已掌握", systemImage: "checkmark.seal.fill")
                            .font(.system(size: 12, weight: .bold, design: .rounded))
                            .foregroundColor(YuwenTheme.bamboo)
                    }
                }

                // 播音卡片（隐藏答案时只显示拼音 + 释义，点击按钮普通话慢速播报两遍 + 例句）
                VStack(spacing: 8) {
                    Text(item.pinyin)
                        .font(.system(size: 24, weight: .heavy, design: .rounded))
                        .foregroundColor(Color(hex: selectedGrade.primaryHex))

                    Text("释义提示：\(item.meaning)")
                        .font(.system(size: 13, weight: .semibold, design: .rounded))
                        .foregroundColor(YuwenTheme.inkSecondary)

                    if dictationShowAnswer {
                        Text(item.word)
                            .font(.system(size: 38, weight: .heavy, design: .serif))
                            .foregroundColor(YuwenTheme.vermilion)
                            .padding(.top, 2)
                        Text("易错提醒：\(item.cautionTip)")
                            .font(.system(size: 12, weight: .semibold, design: .rounded))
                            .foregroundColor(YuwenTheme.vermilionDeep)
                            .multilineTextAlignment(.center)
                    } else {
                        Text(String(repeating: "▢ ", count: item.word.count).trimmingCharacters(in: .whitespaces))
                            .font(.system(size: 30, weight: .bold, design: .rounded))
                            .foregroundColor(YuwenTheme.border)
                    }
                }
                .padding(.vertical, 6)

                HStack(spacing: 10) {
                    Button {
                        SoundManager.shared.playTap()
                        speech.speakDictation(item, includeExample: true, speed: store.profile.speechSpeed)
                    } label: {
                        HStack(spacing: 6) {
                            Image(systemName: "ear.and.waveform")
                            Text("报听写（含例句）")
                        }
                        .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(ChunkySealButtonStyle(
                        fill: Color(hex: selectedGrade.primaryHex),
                        shadow: Color(hex: selectedGrade.deepHex)
                    ))

                    Button {
                        SoundManager.shared.playTap()
                        withAnimation { dictationShowAnswer.toggle() }
                    } label: {
                        HStack(spacing: 5) {
                            Image(systemName: dictationShowAnswer ? "eye.slash" : "eye")
                            Text(dictationShowAnswer ? "隐藏答案" : "核对字形")
                        }
                    }
                    .buttonStyle(ChunkySealButtonStyle(
                        fill: YuwenTheme.amber,
                        shadow: YuwenTheme.amberDeep
                    ))
                }
            }
            .paperCard(cornerRadius: 24, padding: 16)

            // 听写手写纸（孩子听完语音可以直接在屏幕默写）
            VStack(spacing: 10) {
                HStack {
                    Text("听写默写板（用手指直接默写）")
                        .font(.system(size: 13, weight: .bold, design: .rounded))
                        .foregroundColor(YuwenTheme.inkSecondary)
                    Spacer()
                    Button("清空") {
                        dictationStrokes.removeAll()
                        dictationActiveStroke = nil
                    }
                    .font(.system(size: 12, weight: .bold, design: .rounded))
                    .foregroundColor(YuwenTheme.vermilion)
                }

                TianZiGeDrawingPad(
                    guideCharacter: dictationShowAnswer ? String(item.word.prefix(1)) : nil,
                    gridStyle: .tianzige,
                    inkColor: Color(hex: 0x1F242B),
                    strokes: $dictationStrokes,
                    activeStroke: $dictationActiveStroke
                )
                .frame(height: 190)

                if let fb = dictationFeedback {
                    Text(fb)
                        .font(.system(size: 13, weight: .bold, design: .rounded))
                        .foregroundColor(YuwenTheme.bambooDeep)
                }

                // 自评核对按钮
                HStack(spacing: 10) {
                    Button {
                        store.recordDictationResult(word: item, isMastered: false)
                        SoundManager.shared.playWrong()
                        HapticsManager.shared.error()
                        dictationShowAnswer = true
                        dictationFeedback = "已加入错题消除营，稍后再巩固一次！"
                    } label: {
                        HStack(spacing: 5) {
                            Image(systemName: "arrow.triangle.2.circlepath")
                            Text("写错了·入错题")
                        }
                        .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(ChunkySealButtonStyle(
                        fill: YuwenTheme.apricot,
                        shadow: YuwenTheme.apricotDeep
                    ))

                    Button {
                        store.recordDictationResult(word: item, isMastered: true)
                        SoundManager.shared.playVictory()
                        HapticsManager.shared.success()
                        dictationFeedback = "听写全对！墨宝 +12，切到下一个词语~"
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.9) {
                            nextDictationWord()
                        }
                    } label: {
                        HStack(spacing: 5) {
                            Image(systemName: "checkmark.circle.fill")
                            Text("写对了·下一词")
                        }
                        .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(ChunkySealButtonStyle(
                        fill: YuwenTheme.bamboo,
                        shadow: YuwenTheme.bambooDeep
                    ))
                }

                HStack {
                    Button("← 上一词") {
                        dictationIndex = (dictationIndex - 1 + words.count) % words.count
                        resetDictationCard()
                    }
                    .font(.system(size: 13, weight: .bold, design: .rounded))
                    .foregroundColor(YuwenTheme.inkSecondary)

                    Spacer()

                    Button("下一词 →") {
                        nextDictationWord()
                    }
                    .font(.system(size: 13, weight: .bold, design: .rounded))
                    .foregroundColor(Color(hex: selectedGrade.primaryHex))
                }
                .padding(.top, 2)
            }
            .paperCard(cornerRadius: 22, padding: 15)
        }
    }

    private func nextDictationWord() {
        let count = max(1, gradeDictationWords.count)
        dictationIndex = (dictationIndex + 1) % count
        resetDictationCard()
    }

    private func resetDictationCard() {
        dictationShowAnswer = false
        dictationStrokes.removeAll()
        dictationActiveStroke = nil
        dictationFeedback = nil
    }

    // MARK: - 模块 3：诗词飞花令 & 60 秒字词快答

    private var arenaSectionView: some View {
        let columns = [
            GridItem(.flexible(), spacing: 10),
            GridItem(.flexible(), spacing: 10),
            GridItem(.flexible(), spacing: 10)
        ]

        return VStack(spacing: 14) {
            // 诗词飞花令卡片
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    VStack(alignment: .leading, spacing: 3) {
                        SealTagView(text: "国风经典玩法 · 最高 \(store.profile.bestFeihualingScore) 句", color: YuwenTheme.vermilion)
                        Text("诗词飞花令")
                            .font(.system(size: 20, weight: .heavy, design: .serif))
                            .foregroundColor(YuwenTheme.inkPrimary)
                        Text("任选一枚飞花令字印，对出含有该字的千古名句！")
                            .font(.system(size: 12, weight: .medium, design: .rounded))
                            .foregroundColor(YuwenTheme.inkSecondary)
                    }
                    Spacer()
                }

                LazyVGrid(columns: columns, spacing: 10) {
                    ForEach(QuestionGenerator.feihualingKeywords, id: \.self) { kw in
                        Button {
                            onStartSession(.feihualing(keyword: kw))
                        } label: {
                            VStack(spacing: 4) {
                                Text(kw)
                                    .font(.system(size: 26, weight: .heavy, design: .serif))
                                    .foregroundColor(YuwenTheme.vermilion)
                                Text("「\(kw)」字令")
                                    .font(.system(size: 11, weight: .bold, design: .rounded))
                                    .foregroundColor(YuwenTheme.inkSecondary)
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .background(
                                RoundedRectangle(cornerRadius: 16, style: .continuous)
                                    .fill(YuwenTheme.paperCanvas)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                                            .stroke(YuwenTheme.vermilion.opacity(0.45), lineWidth: 1.5)
                                    )
                            )
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
            .paperCard(cornerRadius: 24, padding: 16)

            // 60 秒字词快答闪电战
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        SealTagView(text: "最高纪录：\(store.profile.bestSpeedScore) 题", color: YuwenTheme.amber)
                        Text("\(selectedGrade.title) · 60 秒字词快答")
                            .font(.system(size: 19, weight: .heavy, design: .serif))
                            .foregroundColor(YuwenTheme.inkPrimary)
                        Text("拼音、多音字、成语、古诗与修辞极速混考，冲击连击火焰！")
                            .font(.system(size: 12, weight: .medium, design: .rounded))
                            .foregroundColor(YuwenTheme.inkSecondary)
                    }
                    Spacer()
                }

                Button {
                    onStartSession(.speedDrill(selectedGrade))
                } label: {
                    HStack(spacing: 8) {
                        Image(systemName: "bolt.fill")
                        Text("立刻开启 60 秒挑战")
                    }
                    .frame(maxWidth: .infinity)
                }
                .buttonStyle(ChunkySealButtonStyle(
                    fill: Color(hex: selectedGrade.primaryHex),
                    shadow: Color(hex: selectedGrade.deepHex)
                ))
            }
            .paperCard(cornerRadius: 24, padding: 16)
        }
    }

    // MARK: - 模块 4：错题消除营

    private var mistakeCampSectionView: some View {
        VStack(spacing: 14) {
            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        SealTagView(text: "累计消灭 \(store.profile.mistakesClearedCount) 题", color: YuwenTheme.bamboo)
                        Text("智能错题消除营")
                            .font(.system(size: 20, weight: .heavy, design: .serif))
                            .foregroundColor(YuwenTheme.inkPrimary)
                        Text("自动收录闯关、快答与语音听写错题，答对立即消灭并免费恢复红心！")
                            .font(.system(size: 12, weight: .medium, design: .rounded))
                            .foregroundColor(YuwenTheme.inkSecondary)
                    }
                    Spacer()
                }

                if store.profile.wrongQuestions.isEmpty {
                    VStack(spacing: 8) {
                        Image(systemName: "checkmark.seal.fill")
                            .font(.system(size: 40))
                            .foregroundColor(YuwenTheme.bamboo)
                        Text("太棒啦！当前错题本干干净净，一道错题也没有！")
                            .font(.system(size: 14, weight: .bold, design: .rounded))
                            .foregroundColor(YuwenTheme.inkPrimary)
                            .multilineTextAlignment(.center)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 20)
                } else {
                    Button {
                        onStartSession(.mistakeCamp)
                    } label: {
                        HStack(spacing: 8) {
                            Image(systemName: "shield.lefthalf.filled")
                            Text("开始消灭 \(store.profile.wrongQuestions.count) 道错题（免费回血）")
                        }
                        .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(ChunkySealButtonStyle(
                        fill: YuwenTheme.vermilion,
                        shadow: YuwenTheme.vermilionDeep
                    ))
                }
            }
            .paperCard(cornerRadius: 24, padding: 16)

            ForEach(store.profile.wrongQuestions.prefix(12)) { record in
                VStack(alignment: .leading, spacing: 6) {
                    HStack {
                        SealTagView(text: "\(record.question.grade.shortTitle) · \(record.question.badge)", color: YuwenTheme.apricot)
                        Spacer()
                        Text("错 \(record.mistakeCount) 次")
                            .font(.system(size: 11, weight: .bold, design: .rounded))
                            .foregroundColor(YuwenTheme.vermilion)
                    }
                    Text(record.question.prompt)
                        .font(.system(size: 14, weight: .bold, design: .rounded))
                        .foregroundColor(YuwenTheme.inkPrimary)
                    Text("正解：\(record.question.correctAnswer)")
                        .font(.system(size: 13, weight: .bold, design: .rounded))
                        .foregroundColor(YuwenTheme.bambooDeep)
                    Text(record.question.explanation)
                        .font(.system(size: 12, weight: .medium, design: .rounded))
                        .foregroundColor(YuwenTheme.inkSecondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .paperCard(cornerRadius: 18, padding: 14)
            }
        }
    }
}
