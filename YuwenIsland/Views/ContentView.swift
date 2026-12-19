import SwiftUI

enum MainTab: Hashable {
    case map
    case calligraphy
    case poemDictation
    case pet
    case profile
}

struct ContentView: View {
    @EnvironmentObject private var store: AppStore
    @State private var selectedTab: MainTab = .map
    @State private var activeSession: QuizSessionMode? = nil

    var body: some View {
        Group {
            if !store.profile.hasCompletedOnboarding {
                OnboardingGradeView()
            } else {
                TabView(selection: $selectedTab) {
                    MapTabView(onStartSession: startSession)
                        .tabItem {
                            Label("闯关", systemImage: "map.fill")
                        }
                        .tag(MainTab.map)

                    CalligraphyTabView()
                        .tabItem {
                            Label("练字", systemImage: "pencil.tip.crop.circle")
                        }
                        .tag(MainTab.calligraphy)

                    PoemDictationTabView(onStartSession: startSession)
                        .tabItem {
                            Label("诗听", systemImage: "scroll.fill")
                        }
                        .tag(MainTab.poemDictation)

                    PetTabView()
                        .tabItem {
                            Label("墨墨", systemImage: "pawprint.fill")
                        }
                        .tag(MainTab.pet)

                    ProfileTabView()
                        .tabItem {
                            Label("成长", systemImage: "chart.bar.fill")
                        }
                        .tag(MainTab.profile)
                }
                .tint(Color(hex: store.profile.selectedGrade.primaryHex))
                .fullScreenCover(item: $activeSession) { mode in
                    QuizSessionView(mode: mode, store: store)
                }
            }
        }
    }

    private func startSession(_ mode: QuizSessionMode) {
        SpeechManager.shared.stop()
        SoundManager.shared.playTap()
        HapticsManager.shared.tap()
        activeSession = mode
    }
}

/// 首次启动国风欢迎与小学年级选择页
private struct OnboardingGradeView: View {
    @EnvironmentObject private var store: AppStore
    @State private var nickname: String = ""
    @State private var pickedGrade: GradeLevel = .grade1

    private let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]

    var body: some View {
        ZStack {
            PaperBackgroundView(accentHex: pickedGrade.primaryHex)

            ScrollView(showsIndicators: false) {
                VStack(spacing: 18) {
                    PandaMascotView(
                        stage: .bambooSprout,
                        headAccessory: .roundGlasses,
                        neckAccessory: .redKnot,
                        mood: .cheering,
                        size: 132
                    )
                    .padding(.top, 12)

                    VStack(spacing: 6) {
                        SealTagView(text: "同步统编版新课标 · 1–6年级", color: YuwenTheme.vermilion)
                        Text("欢迎来到「文墨岛」")
                            .font(.system(size: 28, weight: .heavy, design: .serif))
                            .foregroundColor(YuwenTheme.inkPrimary)
                        Text("和小熊猫墨墨一起闯语文岛、描红练字、诵古诗报听写！")
                            .font(.system(size: 14, weight: .medium, design: .rounded))
                            .foregroundColor(YuwenTheme.inkSecondary)
                            .multilineTextAlignment(.center)
                    }

                    VStack(alignment: .leading, spacing: 8) {
                        Text("你的小书童昵称")
                            .font(.system(size: 13, weight: .bold, design: .rounded))
                            .foregroundColor(YuwenTheme.inkSecondary)
                        TextField("例如：乐乐、知行（可不填）", text: $nickname)
                            .font(.system(size: 16, weight: .semibold, design: .rounded))
                            .padding(.horizontal, 14)
                            .padding(.vertical, 12)
                            .background(Color.white)
                            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                            .overlay(
                                RoundedRectangle(cornerRadius: 14, style: .continuous)
                                    .stroke(YuwenTheme.border, lineWidth: 1.5)
                            )
                    }

                    VStack(alignment: .leading, spacing: 10) {
                        Text("选择你的年级（之后随时自由切换）")
                            .font(.system(size: 13, weight: .bold, design: .rounded))
                            .foregroundColor(YuwenTheme.inkSecondary)

                        LazyVGrid(columns: columns, spacing: 12) {
                            ForEach(GradeLevel.allCases) { grade in
                                let selected = pickedGrade == grade
                                Button {
                                    SoundManager.shared.playTap()
                                    HapticsManager.shared.tap()
                                    pickedGrade = grade
                                } label: {
                                    VStack(alignment: .leading, spacing: 6) {
                                        HStack {
                                            Image(systemName: grade.symbolName)
                                                .font(.system(size: 17, weight: .bold))
                                                .foregroundColor(selected ? .white : Color(hex: grade.primaryHex))
                                            Spacer()
                                            if selected {
                                                Image(systemName: "checkmark.seal.fill")
                                                    .foregroundColor(.white)
                                            }
                                        }
                                        Text("\(grade.title) · \(grade.islandName)")
                                            .font(.system(size: 14, weight: .heavy, design: .rounded))
                                            .foregroundColor(selected ? .white : YuwenTheme.inkPrimary)
                                            .lineLimit(1)
                                            .minimumScaleFactor(0.85)
                                        Text(grade.summary)
                                            .font(.system(size: 11, weight: .medium, design: .rounded))
                                            .foregroundColor(selected ? .white.opacity(0.92) : YuwenTheme.inkSecondary)
                                            .lineLimit(2)
                                            .fixedSize(horizontal: false, vertical: true)
                                    }
                                    .padding(13)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .background(
                                        RoundedRectangle(cornerRadius: 18, style: .continuous)
                                            .fill(selected ? Color(hex: grade.primaryHex) : Color.white)
                                            .overlay(
                                                RoundedRectangle(cornerRadius: 18, style: .continuous)
                                                    .stroke(selected ? Color(hex: grade.deepHex) : YuwenTheme.border, lineWidth: 1.8)
                                            )
                                    )
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }

                    Button {
                        SoundManager.shared.playVictory()
                        HapticsManager.shared.success()
                        store.completeOnboarding(nickname: nickname, grade: pickedGrade)
                    } label: {
                        HStack(spacing: 8) {
                            Text("开启\(pickedGrade.title)文墨大冒险")
                            Image(systemName: "arrow.right.circle.fill")
                        }
                        .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(ChunkySealButtonStyle(
                        fill: Color(hex: pickedGrade.primaryHex),
                        shadow: Color(hex: pickedGrade.deepHex)
                    ))
                    .padding(.top, 4)
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 32)
                .frame(maxWidth: 560)
                .frame(maxWidth: .infinity)
            }
        }
    }
}
