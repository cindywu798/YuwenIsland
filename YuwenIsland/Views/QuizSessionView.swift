import SwiftUI

/// 沉浸式国风语文答题界面（支持闯关、60秒字词快答、诗词飞花令、错题消除营）
struct QuizSessionView: View {
    @Environment(\.dismiss) private var dismiss
    @ObservedObject var store: AppStore
    @StateObject private var vm: QuizSessionViewModel

    init(mode: QuizSessionMode, store: AppStore) {
        self.store = store
        _vm = StateObject(wrappedValue: QuizSessionViewModel(mode: mode, store: store))
    }

    private var accentHex: UInt {
        if let q = vm.currentQuestion {
            return q.grade.primaryHex
        }
        return store.profile.selectedGrade.primaryHex
    }

    private var accentColor: Color { Color(hex: accentHex) }
    private var accentDeep: Color {
        if let q = vm.currentQuestion {
            return Color(hex: q.grade.deepHex)
        }
        return Color(hex: store.profile.selectedGrade.deepHex)
    }

    var body: some View {
        ZStack {
            PaperBackgroundView(accentHex: accentHex)

            if let summary = vm.summary {
                summaryView(summary)
            } else if let question = vm.currentQuestion {
                VStack(spacing: 0) {
                    topQuizHeader
                    ScrollView(showsIndicators: false) {
                        VStack(spacing: 14) {
                            questionPromptCard(question)

                            if let aid = question.visualAid {
                                YuwenVisualAidView(
                                    aid: aid,
                                    accentColor: accentColor,
                                    onSpeak: { text in
                                        SpeechManager.shared.speak(text, speed: store.profile.speechSpeed)
                                    }
                                )
                            }

                            if vm.showHint && !vm.hasSubmitted {
                                hintBubble(question.hint)
                            }

                            optionsList(question)

                            if vm.hasSubmitted && !vm.mode.isTimed {
                                feedbackBanner(question)
                            }
                        }
                        .padding(.horizontal, 16)
                        .padding(.top, 10)
                        .padding(.bottom, 24)
                        .frame(maxWidth: 660)
                        .frame(maxWidth: .infinity)
                    }

                    if !vm.mode.isTimed {
                        bottomActionBar
                    }
                }
            }
        }
        .onDisappear {
            vm.stopTimerAndSpeech()
        }
    }

    // MARK: - 顶部进度与体力/计时栏

    private var topQuizHeader: some View {
        VStack(spacing: 8) {
            HStack(spacing: 12) {
                Button {
                    SoundManager.shared.playTap()
                    vm.stopTimerAndSpeech()
                    dismiss()
                } label: {
                    Image(systemName: "xmark")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(YuwenTheme.inkSecondary)
                        .frame(width: 36, height: 36)
                        .background(Circle().fill(Color.white).overlay(Circle().stroke(YuwenTheme.border, lineWidth: 1.2)))
                }
                .buttonStyle(.plain)

                GeometryReader { geo in
                    ZStack(alignment: .leading) {
                        Capsule().fill(YuwenTheme.paperWarm)
                        Capsule()
                            .fill(accentColor)
                            .frame(width: max(10, geo.size.width * vm.progressRatio))
                            .animation(.easeInOut(duration: 0.25), value: vm.progressRatio)
                    }
                }
                .frame(height: 11)

                if vm.mode.isTimed {
                    HStack(spacing: 4) {
                        Image(systemName: "timer")
                        Text("\(vm.remainingSeconds)s")
                    }
                    .font(.system(size: 14, weight: .heavy, design: .rounded))
                    .foregroundColor(vm.remainingSeconds <= 10 ? YuwenTheme.vermilion : YuwenTheme.inkPrimary)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(Capsule().fill(Color.white).overlay(Capsule().stroke(YuwenTheme.border, lineWidth: 1.2)))
                } else if vm.mode.usesHearts {
                    HStack(spacing: 4) {
                        Image(systemName: "heart.fill")
                            .foregroundColor(YuwenTheme.vermilion)
                        Text("\(store.profile.hearts)")
                            .font(.system(size: 14, weight: .heavy, design: .rounded))
                            .foregroundColor(YuwenTheme.inkPrimary)
                    }
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(Capsule().fill(Color.white).overlay(Capsule().stroke(YuwenTheme.border, lineWidth: 1.2)))
                }
            }

            HStack {
                Text(vm.mode.title)
                    .font(.system(size: 12, weight: .bold, design: .rounded))
                    .foregroundColor(YuwenTheme.inkSecondary)
                Spacer()
                if vm.currentCombo >= 2 {
                    HStack(spacing: 3) {
                        Image(systemName: "flame.fill")
                        Text("\(vm.currentCombo) 连击")
                    }
                    .font(.system(size: 12, weight: .heavy, design: .rounded))
                    .foregroundColor(YuwenTheme.apricot)
                }
                Text(vm.questionProgressText)
                    .font(.system(size: 12, weight: .bold, design: .rounded))
                    .foregroundColor(accentColor)
            }
        }
        .padding(.horizontal, 16)
        .padding(.top, 10)
        .padding(.bottom, 6)
    }

    // MARK: - 题干与语音听题卡片

    private func questionPromptCard(_ question: YuwenQuestion) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 8) {
                SealTagView(text: question.badge, color: accentColor)
                Spacer()
                Button {
                    SoundManager.shared.playTap()
                    vm.speakCurrentQuestion()
                } label: {
                    HStack(spacing: 4) {
                        Image(systemName: "speaker.wave.2.fill")
                        Text("听题")
                    }
                    .font(.system(size: 12, weight: .bold, design: .rounded))
                    .foregroundColor(accentColor)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 5)
                    .background(Capsule().fill(accentColor.opacity(0.12)))
                }
                .buttonStyle(.plain)

                if !vm.hasSubmitted && !vm.mode.isTimed {
                    Button {
                        vm.toggleHint()
                    } label: {
                        HStack(spacing: 4) {
                            Image(systemName: "lightbulb.fill")
                            Text("墨墨提示")
                        }
                        .font(.system(size: 12, weight: .bold, design: .rounded))
                        .foregroundColor(YuwenTheme.amberDeep)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 5)
                        .background(Capsule().fill(YuwenTheme.amber.opacity(0.16)))
                    }
                    .buttonStyle(.plain)
                }
            }

            HStack(alignment: .top, spacing: 10) {
                PandaMascotView(
                    stage: store.profile.petStage,
                    headAccessory: store.profile.headAccessory,
                    neckAccessory: store.profile.neckAccessory,
                    mood: vm.mascotMood,
                    size: 56
                )
                Text(question.prompt)
                    .font(.system(size: 17, weight: .bold, design: .rounded))
                    .foregroundColor(YuwenTheme.inkPrimary)
                    .lineSpacing(4)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .paperCard(cornerRadius: 22, padding: 15)
    }

    private func hintBubble(_ hint: String) -> some View {
        HStack(alignment: .top, spacing: 8) {
            Image(systemName: "sparkles")
                .foregroundColor(YuwenTheme.amber)
                .padding(.top, 2)
            Text("墨墨锦囊：\(hint)")
                .font(.system(size: 13, weight: .semibold, design: .rounded))
                .foregroundColor(Color(hex: 0x7A4B0A))
                .fixedSize(horizontal: false, vertical: true)
            Spacer(minLength: 0)
        }
        .padding(12)
        .background(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(Color(hex: 0xFFF7E0))
                .overlay(
                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                        .stroke(YuwenTheme.amber.opacity(0.45), lineWidth: 1.3)
                )
        )
    }

    // MARK: - 选项区

    private func optionsList(_ question: YuwenQuestion) -> some View {
        let letters = ["A", "B", "C", "D"]
        return VStack(spacing: 10) {
            ForEach(Array(question.options.enumerated()), id: \.offset) { idx, option in
                let isSelected = vm.selectedOption == option
                let isCorrectChoice = question.matches(option)

                let bgColor: Color = {
                    if vm.hasSubmitted {
                        if isCorrectChoice { return Color(hex: 0xE7F7EE) }
                        if isSelected { return Color(hex: 0xFDEAEA) }
                        return Color.white
                    }
                    return isSelected ? accentColor.opacity(0.13) : Color.white
                }()

                let strokeColor: Color = {
                    if vm.hasSubmitted {
                        if isCorrectChoice { return YuwenTheme.bamboo }
                        if isSelected { return YuwenTheme.vermilion }
                        return YuwenTheme.border
                    }
                    return isSelected ? accentColor : YuwenTheme.border
                }()

                Button {
                    vm.chooseOption(option)
                } label: {
                    HStack(spacing: 12) {
                        Text(idx < letters.count ? letters[idx] : "•")
                            .font(.system(size: 14, weight: .heavy, design: .rounded))
                            .foregroundColor(isSelected && !vm.hasSubmitted ? .white : strokeColor == YuwenTheme.border ? YuwenTheme.inkSecondary : strokeColor)
                            .frame(width: 30, height: 30)
                            .background(
                                Circle()
                                    .fill(isSelected && !vm.hasSubmitted ? accentColor : strokeColor.opacity(0.14))
                            )

                        Text(option)
                            .font(.system(size: 16, weight: .bold, design: .rounded))
                            .foregroundColor(YuwenTheme.inkPrimary)
                            .multilineTextAlignment(.leading)
                            .fixedSize(horizontal: false, vertical: true)

                        Spacer(minLength: 4)

                        if vm.hasSubmitted && isCorrectChoice {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundColor(YuwenTheme.bamboo)
                                .font(.system(size: 20))
                        } else if vm.hasSubmitted && isSelected && !isCorrectChoice {
                            Image(systemName: "xmark.circle.fill")
                                .foregroundColor(YuwenTheme.vermilion)
                                .font(.system(size: 20))
                        }
                    }
                    .padding(.horizontal, 14)
                    .padding(.vertical, 13)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(
                        RoundedRectangle(cornerRadius: 18, style: .continuous)
                            .fill(bgColor)
                            .overlay(
                                RoundedRectangle(cornerRadius: 18, style: .continuous)
                                    .stroke(strokeColor, lineWidth: isSelected || (vm.hasSubmitted && isCorrectChoice) ? 2.2 : 1.4)
                            )
                    )
                }
                .buttonStyle(.plain)
                .disabled(vm.hasSubmitted)
            }
        }
    }

    // MARK: - 答后国风解析卡

    private func feedbackBanner(_ question: YuwenQuestion) -> some View {
        let color = vm.isCurrentCorrect ? YuwenTheme.bamboo : YuwenTheme.vermilion
        return VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: vm.isCurrentCorrect ? "checkmark.seal.fill" : "book.fill")
                    .foregroundColor(color)
                    .font(.system(size: 18))
                Text(vm.isCurrentCorrect ? "妙哉！回答正确！" : "再细细品读一下吧")
                    .font(.system(size: 16, weight: .heavy, design: .rounded))
                    .foregroundColor(color)
                Spacer()
                Button {
                    SpeechManager.shared.speak(question.explanation, speed: store.profile.speechSpeed)
                } label: {
                    HStack(spacing: 4) {
                        Image(systemName: "speaker.wave.2.fill")
                        Text("听解析")
                    }
                    .font(.system(size: 11, weight: .bold, design: .rounded))
                    .foregroundColor(color)
                    .padding(.horizontal, 9)
                    .padding(.vertical, 4)
                    .background(Capsule().fill(color.opacity(0.14)))
                }
                .buttonStyle(.plain)
            }

            if !vm.isCurrentCorrect {
                Text("正确答案：\(question.correctAnswer)")
                    .font(.system(size: 14, weight: .bold, design: .rounded))
                    .foregroundColor(YuwenTheme.inkPrimary)
            }

            Text(question.explanation)
                .font(.system(size: 13, weight: .medium, design: .rounded))
                .foregroundColor(YuwenTheme.inkSecondary)
                .lineSpacing(3)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(color.opacity(0.09))
                .overlay(
                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                        .stroke(color.opacity(0.4), lineWidth: 1.5)
                )
        )
    }

    // MARK: - 底部确认/下一题按钮

    private var bottomActionBar: some View {
        VStack(spacing: 0) {
            Divider().background(YuwenTheme.border)
            Group {
                if !vm.hasSubmitted {
                    let canSubmit = vm.selectedOption != nil
                    Button {
                        vm.submitAnswer()
                    } label: {
                        Text("提交答案")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(ChunkySealButtonStyle(
                        fill: canSubmit ? accentColor : Color(hex: 0xD3CCC0),
                        shadow: canSubmit ? accentDeep : Color(hex: 0xB8B0A0)
                    ))
                    .disabled(!canSubmit)
                } else {
                    Button {
                        SoundManager.shared.playTap()
                        vm.advanceQuestion()
                    } label: {
                        HStack(spacing: 6) {
                            Text(vm.currentIndex + 1 < vm.questions.count ? "下一题" : "查看本关成绩")
                            Image(systemName: "arrow.right")
                        }
                        .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(ChunkySealButtonStyle(
                        fill: vm.isCurrentCorrect ? YuwenTheme.bamboo : YuwenTheme.apricot,
                        shadow: vm.isCurrentCorrect ? YuwenTheme.bambooDeep : YuwenTheme.apricotDeep
                    ))
                }
            }
            .padding(.horizontal, 16)
            .padding(.top, 12)
            .padding(.bottom, 16)
            .frame(maxWidth: 660)
        }
        .background(YuwenTheme.paperCanvas.opacity(0.96))
    }

    // MARK: - 通关结算卡片

    private func summaryView(_ summary: QuizSummary) -> some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 18) {
                PandaMascotView(
                    stage: store.profile.petStage,
                    headAccessory: store.profile.headAccessory,
                    neckAccessory: store.profile.neckAccessory,
                    mood: summary.passed ? .cheering : .thinking,
                    size: 130
                )
                .padding(.top, 24)

                VStack(spacing: 6) {
                    Text(summary.outOfHearts ? "红心耗尽啦，下次一定行！" : (summary.passed ? "文墨闯关大捷！" : "继续加油，差一点就通关啦！"))
                        .font(.system(size: 25, weight: .heavy, design: .serif))
                        .foregroundColor(YuwenTheme.inkPrimary)

                    HStack(spacing: 8) {
                        ForEach(1...3, id: \.self) { star in
                            Image(systemName: star <= summary.stars ? "star.fill" : "star")
                                .font(.system(size: 32, weight: .bold))
                                .foregroundColor(star <= summary.stars ? YuwenTheme.gold : Color(hex: 0xD5CEBF))
                        }
                    }
                    .padding(.vertical, 4)

                    if summary.evolved {
                        SealTagView(text: "🎉 墨墨进化为「\(store.profile.petStage.title)」！", color: YuwenTheme.vermilion)
                    }
                }

                HStack(spacing: 10) {
                    summaryStat(title: "答对题数", value: "\(summary.correctCount)/\(summary.totalCount)", color: YuwenTheme.bamboo)
                    summaryStat(title: "最高连击", value: "\(summary.bestCombo) 连", color: YuwenTheme.apricot)
                    summaryStat(title: "收获墨宝", value: "+\(summary.coinsEarned)", color: YuwenTheme.amber)
                    summaryStat(title: "成长经验", value: "+\(summary.xpEarned)", color: YuwenTheme.wisteria)
                }

                Button {
                    SoundManager.shared.playTap()
                    dismiss()
                } label: {
                    Text("凯旋返回文墨岛")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(ChunkySealButtonStyle(
                    fill: accentColor,
                    shadow: accentDeep
                ))
                .padding(.top, 8)
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 32)
            .frame(maxWidth: 560)
            .frame(maxWidth: .infinity)
        }
    }

    private func summaryStat(title: String, value: String, color: Color) -> some View {
        VStack(spacing: 5) {
            Text(value)
                .font(.system(size: 16, weight: .heavy, design: .rounded))
                .foregroundColor(color)
            Text(title)
                .font(.system(size: 11, weight: .semibold, design: .rounded))
                .foregroundColor(YuwenTheme.inkSecondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 14)
        .paperCard(cornerRadius: 16, padding: 6)
    }
}
