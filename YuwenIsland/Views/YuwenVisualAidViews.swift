import SwiftUI

/// 国风语文答题可视化图解卡片（拼音声调山坡、汉字偏旁拆解、红印古诗卷轴、四方印章成语、句脉诊室、线装微阅读）
struct YuwenVisualAidView: View {
    let aid: YuwenVisualAid
    let accentColor: Color
    var onSpeak: ((String) -> Void)? = nil

    var body: some View {
        switch aid {
        case .pinyinTone(let character, let pinyinDisplay, let tone, let breakdown):
            PinyinToneAidCard(
                character: character,
                pinyinDisplay: pinyinDisplay,
                tone: tone,
                breakdown: breakdown,
                accentColor: accentColor,
                onSpeak: onSpeak
            )
        case .radicalSplit(let leftPart, let rightPart, let resultChar, let ruleNote):
            RadicalSplitAidCard(
                leftPart: leftPart,
                rightPart: rightPart,
                resultChar: resultChar,
                ruleNote: ruleNote,
                accentColor: accentColor
            )
        case .poemScroll(let title, let author, let line1, let line2):
            PoemScrollAidCard(
                title: title,
                author: author,
                line1: line1,
                line2: line2,
                onSpeak: onSpeak
            )
        case .idiomTiles(let chars, let originNote):
            IdiomTilesAidCard(
                chars: chars,
                originNote: originNote,
                accentColor: accentColor
            )
        case .sentenceClinic(let tag, let sentence, let highlight):
            SentenceClinicAidCard(
                tag: tag,
                sentence: sentence,
                highlight: highlight,
                accentColor: accentColor
            )
        case .readingPassage(let title, let body):
            ReadingPassageAidCard(
                title: title,
                passageBody: body,
                onSpeak: onSpeak
            )
        }
    }
}

// MARK: - 1. 拼音声调山坡卡

private struct PinyinToneAidCard: View {
    let character: String
    let pinyinDisplay: String
    let tone: Int
    let breakdown: String
    let accentColor: Color
    var onSpeak: ((String) -> Void)?

    var body: some View {
        HStack(spacing: 14) {
            // 迷你田字格大字
            ZStack {
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .fill(YuwenTheme.paperCanvas)
                    .frame(width: 68, height: 68)
                    .overlay(
                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                            .stroke(YuwenTheme.vermilion.opacity(0.45), lineWidth: 1.5)
                    )
                // 十字虚线
                Path { p in
                    p.move(to: CGPoint(x: 34, y: 4))
                    p.addLine(to: CGPoint(x: 34, y: 64))
                    p.move(to: CGPoint(x: 4, y: 34))
                    p.addLine(to: CGPoint(x: 64, y: 34))
                }
                .stroke(YuwenTheme.vermilion.opacity(0.25), style: StrokeStyle(lineWidth: 1, dash: [3, 3]))
                .frame(width: 68, height: 68)

                Text(character)
                    .font(.system(size: 36, weight: .bold, design: .serif))
                    .foregroundColor(YuwenTheme.inkPrimary)
            }

            VStack(alignment: .leading, spacing: 6) {
                HStack(spacing: 8) {
                    Text(pinyinDisplay)
                        .font(.system(size: 20, weight: .heavy, design: .rounded))
                        .foregroundColor(accentColor)
                    if let onSpeak {
                        Button {
                            onSpeak(character)
                        } label: {
                            Image(systemName: "speaker.wave.2.fill")
                                .font(.system(size: 13, weight: .bold))
                                .foregroundColor(.white)
                                .padding(6)
                                .background(Circle().fill(accentColor))
                        }
                        .buttonStyle(.plain)
                    }
                }
                Text(breakdown)
                    .font(.system(size: 12, weight: .semibold, design: .rounded))
                    .foregroundColor(YuwenTheme.inkSecondary)

                // 四声调小曲线示意
                HStack(spacing: 6) {
                    ForEach(1...4, id: \.self) { idx in
                        let active = idx == tone
                        Text(toneSymbol(idx))
                            .font(.system(size: 12, weight: .bold, design: .rounded))
                            .foregroundColor(active ? .white : YuwenTheme.inkSecondary)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 3)
                            .background(
                                Capsule().fill(active ? accentColor : YuwenTheme.paperWarm)
                            )
                    }
                }
            }
            Spacer(minLength: 0)
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(Color.white)
                .overlay(
                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                        .stroke(accentColor.opacity(0.3), lineWidth: 1.5)
                )
        )
    }

    private func toneSymbol(_ t: Int) -> String {
        switch t {
        case 1: return "一声 ¯"
        case 2: return "二声 ˊ"
        case 3: return "三声 ˇ"
        default: return "四声 ˋ"
        }
    }
}

// MARK: - 2. 汉字偏旁构字图解卡

private struct RadicalSplitAidCard: View {
    let leftPart: String
    let rightPart: String
    let resultChar: String
    let ruleNote: String
    let accentColor: Color

    var body: some View {
        VStack(spacing: 10) {
            HStack(spacing: 10) {
                partTile(leftPart, bg: accentColor.opacity(0.14), fg: accentColor)
                Text("+")
                    .font(.system(size: 18, weight: .heavy, design: .rounded))
                    .foregroundColor(YuwenTheme.inkSecondary)
                partTile(rightPart, bg: YuwenTheme.paperWarm, fg: YuwenTheme.inkPrimary)
                Text("=")
                    .font(.system(size: 18, weight: .heavy, design: .rounded))
                    .foregroundColor(YuwenTheme.inkSecondary)
                Text(resultChar)
                    .font(.system(size: 28, weight: .bold, design: .serif))
                    .foregroundColor(resultChar == "?" ? YuwenTheme.vermilion : YuwenTheme.inkPrimary)
                    .frame(width: 52, height: 52)
                    .background(
                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                            .fill(YuwenTheme.paperCanvas)
                            .overlay(
                                RoundedRectangle(cornerRadius: 12, style: .continuous)
                                    .stroke(YuwenTheme.vermilion.opacity(0.5), lineWidth: 1.5)
                            )
                    )
            }
            HStack(spacing: 6) {
                Image(systemName: "lightbulb.fill")
                    .font(.system(size: 12))
                    .foregroundColor(YuwenTheme.amber)
                Text(ruleNote)
                    .font(.system(size: 12, weight: .semibold, design: .rounded))
                    .foregroundColor(YuwenTheme.inkSecondary)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(Color.white)
                .overlay(
                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                        .stroke(YuwenTheme.border, lineWidth: 1.5)
                )
        )
    }

    private func partTile(_ text: String, bg: Color, fg: Color) -> some View {
        Text(text)
            .font(.system(size: text.count > 2 ? 13 : 20, weight: .bold, design: .rounded))
            .foregroundColor(fg)
            .padding(.horizontal, 12)
            .frame(minWidth: 50, minHeight: 48)
            .background(
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .fill(bg)
            )
    }
}

// MARK: - 3. 古诗红印宣纸卷轴卡

private struct PoemScrollAidCard: View {
    let title: String
    let author: String
    let line1: String
    let line2: String
    var onSpeak: ((String) -> Void)?

    var body: some View {
        VStack(spacing: 8) {
            HStack {
                SealTagView(text: "诗韵卷轴", color: YuwenTheme.vermilion)
                Spacer()
                Text("《\(title)》· \(author)")
                    .font(.system(size: 13, weight: .bold, design: .serif))
                    .foregroundColor(YuwenTheme.inkSecondary)
                if let onSpeak {
                    Button {
                        onSpeak("\(title)，\(author)。\(line1) \(line2)")
                    } label: {
                        Image(systemName: "speaker.wave.2.fill")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundColor(YuwenTheme.vermilion)
                            .padding(6)
                            .background(Circle().fill(YuwenTheme.vermilion.opacity(0.12)))
                    }
                    .buttonStyle(.plain)
                }
            }

            VStack(spacing: 5) {
                Text(line1)
                    .font(.system(size: 20, weight: .bold, design: .serif))
                    .foregroundColor(YuwenTheme.inkPrimary)
                Text(line2)
                    .font(.system(size: 20, weight: .bold, design: .serif))
                    .foregroundColor(line2.contains("_") || line2.contains("（") ? YuwenTheme.vermilion : YuwenTheme.inkPrimary)
            }
            .multilineTextAlignment(.center)
            .padding(.vertical, 6)
        }
        .padding(14)
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(YuwenTheme.paperCanvas)
                .overlay(
                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                        .stroke(YuwenTheme.vermilion.opacity(0.32), lineWidth: 1.6)
                )
        )
    }
}

// MARK: - 4. 四方宣纸印章成语卡

private struct IdiomTilesAidCard: View {
    let chars: [String]
    let originNote: String
    let accentColor: Color

    var body: some View {
        VStack(spacing: 10) {
            HStack(spacing: 10) {
                ForEach(Array(chars.enumerated()), id: \.offset) { _, ch in
                    let isBlank = ch == "?"
                    Text(ch)
                        .font(.system(size: ch.count > 1 ? 15 : 24, weight: .bold, design: .serif))
                        .foregroundColor(isBlank ? YuwenTheme.vermilion : YuwenTheme.inkPrimary)
                        .frame(width: 54, height: 54)
                        .background(
                            RoundedRectangle(cornerRadius: 12, style: .continuous)
                                .fill(isBlank ? YuwenTheme.vermilion.opacity(0.10) : YuwenTheme.paperCanvas)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                                        .stroke(isBlank ? YuwenTheme.vermilion : accentColor.opacity(0.45), lineWidth: 1.6)
                                )
                        )
                }
            }
            Text(originNote)
                .font(.system(size: 12, weight: .semibold, design: .rounded))
                .foregroundColor(YuwenTheme.inkSecondary)
        }
        .frame(maxWidth: .infinity)
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(Color.white)
                .overlay(
                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                        .stroke(YuwenTheme.border, lineWidth: 1.5)
                )
        )
    }
}

// MARK: - 5. 句脉诊室卡片

private struct SentenceClinicAidCard: View {
    let tag: String
    let sentence: String
    let highlight: String
    let accentColor: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                SealTagView(text: tag, color: accentColor)
                Spacer()
                Text(highlight)
                    .font(.system(size: 12, weight: .bold, design: .rounded))
                    .foregroundColor(accentColor)
            }
            Text(sentence)
                .font(.system(size: 16, weight: .semibold, design: .rounded))
                .foregroundColor(YuwenTheme.inkPrimary)
                .fixedSize(horizontal: false, vertical: true)
                .lineSpacing(4)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(accentColor.opacity(0.07))
                .overlay(
                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                        .stroke(accentColor.opacity(0.28), lineWidth: 1.4)
                )
        )
    }
}

// MARK: - 6. 线装微阅读书页卡片

private struct ReadingPassageAidCard: View {
    let title: String
    let passageBody: String
    var onSpeak: ((String) -> Void)?

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                SealTagView(text: "微阅读 · 《\(title)》", color: YuwenTheme.wisteria)
                Spacer()
                if let onSpeak {
                    Button {
                        onSpeak("\(title)。\(passageBody)")
                    } label: {
                        HStack(spacing: 4) {
                            Image(systemName: "speaker.wave.2.fill")
                            Text("朗读短文")
                        }
                        .font(.system(size: 11, weight: .bold, design: .rounded))
                        .foregroundColor(YuwenTheme.wisteria)
                        .padding(.horizontal, 9)
                        .padding(.vertical, 4)
                        .background(Capsule().fill(YuwenTheme.wisteria.opacity(0.12)))
                    }
                    .buttonStyle(.plain)
                }
            }
            Text(passageBody)
                .font(.system(size: 14, weight: .medium, design: .serif))
                .foregroundColor(YuwenTheme.inkPrimary)
                .lineSpacing(5)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(YuwenTheme.paperCanvas)
                .overlay(
                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                        .stroke(YuwenTheme.wisteria.opacity(0.32), lineWidth: 1.5)
                )
        )
    }
}
