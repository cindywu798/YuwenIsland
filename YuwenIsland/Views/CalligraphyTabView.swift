import SwiftUI

/// 单条书法笔划数据（记录点坐标与笔锋宽度）
struct CalligraphyPoint {
    let location: CGPoint
    let width: CGFloat
}

struct CalligraphyStroke: Identifiable {
    let id = UUID()
    let color: Color
    var points: [CalligraphyPoint]
}

enum GridGuideStyle: String, CaseIterable, Identifiable {
    case tianzige = "田字格"
    case mizige = "米字格"

    var id: String { rawValue }
}

enum InkColorOption: String, CaseIterable, Identifiable {
    case inkBlack = "徽墨"
    case vermilion = "朱砂"
    case bamboo = "竹青"

    var id: String { rawValue }

    var color: Color {
        switch self {
        case .inkBlack: return Color(hex: 0x1F242B)
        case .vermilion: return YuwenTheme.vermilion
        case .bamboo: return YuwenTheme.bambooDeep
        }
    }
}

/// 互动田字格 / 米字格毛笔描红练字坊（支持 1–6 年级 36 个核心必写汉字）
struct CalligraphyTabView: View {
    @EnvironmentObject private var store: AppStore

    @State private var selectedGrade: GradeLevel = .grade1
    @State private var selectedCharId: String = "c_g1_1"
    @State private var gridStyle: GridGuideStyle = .tianzige
    @State private var inkOption: InkColorOption = .inkBlack
    @State private var showGuideChar: Bool = true
    @State private var strokes: [CalligraphyStroke] = []
    @State private var activeStroke: CalligraphyStroke? = nil
    @State private var stampBanner: String? = nil

    private var gradeChars: [CalligraphyCharacter] {
        YuwenContentCatalog.calligraphyChars(for: selectedGrade)
    }

    private var currentChar: CalligraphyCharacter {
        gradeChars.first(where: { $0.id == selectedCharId }) ?? gradeChars[0]
    }

    private var isPracticed: Bool {
        store.profile.practicedCharacters.contains(currentChar.character)
    }

    var body: some View {
        NavigationStack {
            ZStack {
                PaperBackgroundView(accentHex: selectedGrade.primaryHex)

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 14) {
                        headerBar
                        gradePickerRow
                        characterChipStrip
                        canvasCard
                        characterGuideCard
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
                if let first = YuwenContentCatalog.calligraphyChars(for: selectedGrade).first {
                    selectedCharId = first.id
                }
            }
        }
    }

    // MARK: - 顶部标题与打卡统计

    private var headerBar: some View {
        HStack {
            VStack(alignment: .leading, spacing: 3) {
                Text("墨香练字坊")
                    .font(.system(size: 24, weight: .heavy, design: .serif))
                    .foregroundColor(YuwenTheme.inkPrimary)
                Text("一笔一画练就工整汉字 · 速度感应毛笔笔锋")
                    .font(.system(size: 12, weight: .medium, design: .rounded))
                    .foregroundColor(YuwenTheme.inkSecondary)
            }
            Spacer()
            SealTagView(
                text: "已练 \(store.profile.practicedCharacters.count)/\(YuwenContentCatalog.calligraphyChars.count) 字",
                color: YuwenTheme.vermilion
            )
        }
    }

    private var gradePickerRow: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(GradeLevel.allCases) { grade in
                    let active = grade == selectedGrade
                    Button {
                        SoundManager.shared.playTap()
                        HapticsManager.shared.tap()
                        selectedGrade = grade
                        if let first = YuwenContentCatalog.calligraphyChars(for: grade).first {
                            selectedCharId = first.id
                        }
                        clearCanvas()
                    } label: {
                        Text(grade.title)
                            .font(.system(size: 13, weight: .bold, design: .rounded))
                            .foregroundColor(active ? .white : YuwenTheme.inkPrimary)
                            .padding(.horizontal, 13)
                            .padding(.vertical, 7)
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

    private var characterChipStrip: some View {
        HStack(spacing: 8) {
            ForEach(gradeChars) { item in
                let selected = item.id == currentChar.id
                let done = store.profile.practicedCharacters.contains(item.character)
                Button {
                    SoundManager.shared.playTap()
                    HapticsManager.shared.tap()
                    selectedCharId = item.id
                    clearCanvas()
                } label: {
                    ZStack(alignment: .topTrailing) {
                        VStack(spacing: 2) {
                            Text(item.character)
                                .font(.system(size: 22, weight: .bold, design: .serif))
                                .foregroundColor(selected ? .white : YuwenTheme.inkPrimary)
                            Text(item.pinyin)
                                .font(.system(size: 10, weight: .semibold, design: .rounded))
                                .foregroundColor(selected ? .white.opacity(0.9) : YuwenTheme.inkSecondary)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                        .background(
                            RoundedRectangle(cornerRadius: 14, style: .continuous)
                                .fill(selected ? Color(hex: selectedGrade.primaryHex) : Color.white)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                                        .stroke(selected ? Color(hex: selectedGrade.deepHex) : YuwenTheme.border, lineWidth: 1.4)
                                )
                        )

                        if done {
                            Image(systemName: "checkmark.circle.fill")
                                .font(.system(size: 13))
                                .foregroundColor(selected ? YuwenTheme.gold : YuwenTheme.bamboo)
                                .offset(x: 4, y: -4)
                        }
                    }
                }
                .buttonStyle(.plain)
            }
        }
    }

    // MARK: - 互动田字格 / 米字格描红画板

    private var canvasCard: some View {
        VStack(spacing: 12) {
            // 汉字注音 + 朗读 + 格线切换
            HStack {
                HStack(spacing: 10) {
                    Text(currentChar.pinyin)
                        .font(.system(size: 22, weight: .heavy, design: .rounded))
                        .foregroundColor(Color(hex: selectedGrade.primaryHex))
                    Button {
                        SoundManager.shared.playTap()
                        SpeechManager.shared.speak(
                            "\(currentChar.character)，\(currentChar.words.first ?? "")。\(currentChar.sampleSentence)",
                            speed: store.profile.speechSpeed
                        )
                    } label: {
                        HStack(spacing: 4) {
                            Image(systemName: "speaker.wave.2.fill")
                            Text("读音")
                        }
                        .font(.system(size: 12, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 5)
                        .background(Capsule().fill(Color(hex: selectedGrade.primaryHex)))
                    }
                    .buttonStyle(.plain)
                }

                Spacer()

                Picker("格线", selection: $gridStyle) {
                    ForEach(GridGuideStyle.allCases) { style in
                        Text(style.rawValue).tag(style)
                    }
                }
                .pickerStyle(.segmented)
                .frame(width: 134)
            }

            // 宣纸手写画布
            ZStack {
                TianZiGeDrawingPad(
                    guideCharacter: showGuideChar ? currentChar.character : nil,
                    gridStyle: gridStyle,
                    inkColor: inkOption.color,
                    strokes: $strokes,
                    activeStroke: $activeStroke
                )
                .frame(width: 272, height: 272)

                if let banner = stampBanner {
                    VStack(spacing: 4) {
                        Image(systemName: "seal.fill")
                            .font(.system(size: 28))
                            .foregroundColor(YuwenTheme.vermilion)
                        Text(banner)
                            .font(.system(size: 13, weight: .heavy, design: .rounded))
                            .foregroundColor(YuwenTheme.vermilion)
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                    .background(
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .fill(YuwenTheme.paperCanvas.opacity(0.95))
                            .overlay(
                                RoundedRectangle(cornerRadius: 16, style: .continuous)
                                    .stroke(YuwenTheme.vermilion, lineWidth: 2)
                            )
                    )
                    .transition(.scale.combined(with: .opacity))
                }
            }

            // 工具栏：墨色、描红底字、撤销、清空
            HStack(spacing: 10) {
                HStack(spacing: 6) {
                    ForEach(InkColorOption.allCases) { option in
                        Button {
                            SoundManager.shared.playTap()
                            inkOption = option
                        } label: {
                            Circle()
                                .fill(option.color)
                                .frame(width: 24, height: 24)
                                .overlay(
                                    Circle()
                                        .stroke(Color.white, lineWidth: inkOption == option ? 2.5 : 0)
                                        .padding(2)
                                )
                                .overlay(
                                    Circle()
                                        .stroke(option.color, lineWidth: inkOption == option ? 2 : 0)
                                )
                        }
                        .buttonStyle(.plain)
                    }
                }

                Spacer()

                toolPill(icon: showGuideChar ? "eye.fill" : "eye.slash.fill", title: "描红") {
                    showGuideChar.toggle()
                }
                toolPill(icon: "arrow.uturn.backward", title: "撤销") {
                    if !strokes.isEmpty {
                        strokes.removeLast()
                    }
                }
                toolPill(icon: "trash", title: "清空") {
                    clearCanvas()
                }
            }

            // 打卡盖章按钮
            Button {
                submitPractice()
            } label: {
                HStack(spacing: 8) {
                    Image(systemName: isPracticed ? "seal.fill" : "checkmark.seal.fill")
                    Text(isPracticed ? "再临摹一遍 · 巩固盖章" : "写好啦！盖上墨宝印章")
                }
                .frame(maxWidth: .infinity)
            }
            .buttonStyle(ChunkySealButtonStyle(
                fill: strokes.isEmpty ? Color(hex: 0xCFC7B8) : YuwenTheme.vermilion,
                shadow: strokes.isEmpty ? Color(hex: 0xB5AC9B) : YuwenTheme.vermilionDeep
            ))
            .disabled(strokes.isEmpty)
        }
        .paperCard(cornerRadius: 24, padding: 16)
    }

    private func toolPill(icon: String, title: String, action: @escaping () -> Void) -> some View {
        Button {
            SoundManager.shared.playTap()
            HapticsManager.shared.tap()
            action()
        } label: {
            HStack(spacing: 4) {
                Image(systemName: icon)
                    .font(.system(size: 11, weight: .bold))
                Text(title)
                    .font(.system(size: 12, weight: .bold, design: .rounded))
            }
            .foregroundColor(YuwenTheme.inkPrimary)
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(
                Capsule()
                    .fill(YuwenTheme.paperWarm)
                    .overlay(Capsule().stroke(YuwenTheme.border, lineWidth: 1))
            )
        }
        .buttonStyle(.plain)
    }

    // MARK: - 汉字结构、笔顺、组词与书写秘诀卡片

    private var characterGuideCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 8) {
                SealTagView(text: "部首：\(currentChar.radical)", color: YuwenTheme.bamboo)
                SealTagView(text: currentChar.structure, color: YuwenTheme.celadon)
                SealTagView(text: "共 \(currentChar.strokeCount) 画", color: YuwenTheme.amber)
                Spacer()
            }

            VStack(alignment: .leading, spacing: 4) {
                Text("标准笔顺")
                    .font(.system(size: 12, weight: .bold, design: .rounded))
                    .foregroundColor(YuwenTheme.inkSecondary)
                Text(currentChar.strokeOrderHint)
                    .font(.system(size: 14, weight: .semibold, design: .rounded))
                    .foregroundColor(YuwenTheme.inkPrimary)
                    .fixedSize(horizontal: false, vertical: true)
            }

            HStack(spacing: 8) {
                Text("组词")
                    .font(.system(size: 12, weight: .bold, design: .rounded))
                    .foregroundColor(YuwenTheme.inkSecondary)
                ForEach(currentChar.words, id: \.self) { w in
                    Text(w)
                        .font(.system(size: 13, weight: .bold, design: .rounded))
                        .foregroundColor(YuwenTheme.inkPrimary)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(Capsule().fill(YuwenTheme.paperWarm))
                }
            }

            Text("例句：\(currentChar.sampleSentence)")
                .font(.system(size: 13, weight: .medium, design: .serif))
                .foregroundColor(YuwenTheme.inkPrimary)
                .fixedSize(horizontal: false, vertical: true)

            HStack(alignment: .top, spacing: 6) {
                Image(systemName: "paintbrush.pointed.fill")
                    .foregroundColor(YuwenTheme.vermilion)
                    .font(.system(size: 13))
                    .padding(.top, 2)
                Text("书写秘诀：\(currentChar.writingTip)")
                    .font(.system(size: 13, weight: .semibold, design: .rounded))
                    .foregroundColor(YuwenTheme.vermilionDeep)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(10)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .fill(YuwenTheme.vermilion.opacity(0.08))
            )
        }
        .paperCard(cornerRadius: 22, padding: 15)
    }

    private func clearCanvas() {
        strokes.removeAll()
        activeStroke = nil
        stampBanner = nil
    }

    private func submitPractice() {
        let totalPoints = strokes.reduce(0) { $0 + $1.points.count }
        guard totalPoints >= 10 else {
            SoundManager.shared.playWrong()
            HapticsManager.shared.error()
            withAnimation {
                stampBanner = "再认真多写几笔哦！"
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.4) {
                withAnimation { stampBanner = nil }
            }
            return
        }

        let res = store.recordCalligraphyPractice(character: currentChar.character)
        SoundManager.shared.playVictory()
        HapticsManager.shared.success()
        withAnimation(.spring(response: 0.35, dampingFraction: 0.7)) {
            stampBanner = "笔势工整！墨宝 +\(res.coins) · 经验 +\(res.xp)"
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
            withAnimation { stampBanner = nil }
        }
    }
}

/// 可复用的宣纸田字格 / 米字格毛笔手写组件（练字坊与语音听写共用）
struct TianZiGeDrawingPad: View {
    let guideCharacter: String?
    let gridStyle: GridGuideStyle
    let inkColor: Color
    @Binding var strokes: [CalligraphyStroke]
    @Binding var activeStroke: CalligraphyStroke?

    var body: some View {
        ZStack {
            // 宣纸底色
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(YuwenTheme.paperCanvas)

            // 田字格 / 米字格朱砂虚线
            GeometryReader { geo in
                let w = geo.size.width
                let h = geo.size.height
                Path { path in
                    path.move(to: CGPoint(x: w / 2, y: 0))
                    path.addLine(to: CGPoint(x: w / 2, y: h))
                    path.move(to: CGPoint(x: 0, y: h / 2))
                    path.addLine(to: CGPoint(x: w, y: h / 2))
                    if gridStyle == .mizige {
                        path.move(to: CGPoint(x: 0, y: 0))
                        path.addLine(to: CGPoint(x: w, y: h))
                        path.move(to: CGPoint(x: w, y: 0))
                        path.addLine(to: CGPoint(x: 0, y: h))
                    }
                }
                .stroke(YuwenTheme.vermilion.opacity(0.32), style: StrokeStyle(lineWidth: 1.2, dash: [6, 5]))
            }
            .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))

            // 描红底字水印
            if let guideCharacter {
                Text(guideCharacter)
                    .font(.system(size: 186, weight: .regular, design: .serif))
                    .foregroundColor(YuwenTheme.vermilion.opacity(0.16))
                    .allowsHitTesting(false)
            }

            // 动态笔锋毛笔笔迹画布
            Canvas { context, _ in
                for stroke in strokes {
                    drawStroke(stroke, in: &context)
                }
                if let current = activeStroke {
                    drawStroke(current, in: &context)
                }
            }
            .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))

            // 朱红双线外框
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .stroke(YuwenTheme.vermilion.opacity(0.65), lineWidth: 2.2)
                .allowsHitTesting(false)
        }
        .contentShape(Rectangle())
        .highPriorityGesture(
            DragGesture(minimumDistance: 0)
                .onChanged { value in
                    let loc = value.location
                    if activeStroke == nil {
                        activeStroke = CalligraphyStroke(
                            color: inkColor,
                            points: [CalligraphyPoint(location: loc, width: 10.5)]
                        )
                    } else if var current = activeStroke {
                        let last = current.points.last?.location ?? loc
                        let dist = hypot(loc.x - last.x, loc.y - last.y)
                        // 速度越慢笔锋越粗，行笔越快笔锋越秀气
                        let targetWidth = max(4.2, min(12.0, 12.2 - dist * 0.28))
                        let prevWidth = current.points.last?.width ?? 9.0
                        let smoothWidth = prevWidth * 0.65 + targetWidth * 0.35
                        current.points.append(CalligraphyPoint(location: loc, width: smoothWidth))
                        activeStroke = current
                    }
                }
                .onEnded { _ in
                    if let finished = activeStroke {
                        strokes.append(finished)
                        activeStroke = nil
                    }
                }
        )
    }

    private func drawStroke(_ stroke: CalligraphyStroke, in context: inout GraphicsContext) {
        guard !stroke.points.isEmpty else { return }
        if stroke.points.count == 1 {
            let p = stroke.points[0]
            let r = p.width / 2
            context.fill(
                Path(ellipseIn: CGRect(x: p.location.x - r, y: p.location.y - r, width: p.width, height: p.width)),
                with: .color(stroke.color)
            )
            return
        }

        for idx in 1..<stroke.points.count {
            let p0 = stroke.points[idx - 1]
            let p1 = stroke.points[idx]
            var segment = Path()
            segment.move(to: p0.location)
            segment.addLine(to: p1.location)
            let width = (p0.width + p1.width) * 0.5
            context.stroke(
                segment,
                with: .color(stroke.color),
                style: StrokeStyle(lineWidth: width, lineCap: .round, lineJoin: .round)
            )
        }
    }
}
