import SwiftUI

/// 闯关主地图：1–6 年级国风主题岛屿 + 24 单元 72 关蜿蜒学习路线
struct MapTabView: View {
    @EnvironmentObject private var store: AppStore
    let onStartSession: (QuizSessionMode) -> Void

    @State private var selectedStageForSheet: AdventureStage? = nil
    @State private var showNoHeartsAlert: Bool = false

    private var currentGrade: GradeLevel {
        store.profile.selectedGrade
    }

    private var gradeColor: Color {
        Color(hex: currentGrade.primaryHex)
    }

    private var gradeDeep: Color {
        Color(hex: currentGrade.deepHex)
    }

    var body: some View {
        NavigationStack {
            ZStack {
                PaperBackgroundView(accentHex: currentGrade.primaryHex)

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 16) {
                        topStatusBar
                        gradeSelectorStrip
                        islandHeroCard
                        dailyGoalCard
                        unitsMapList
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 10)
                    .padding(.bottom, 28)
                    .frame(maxWidth: 680)
                    .frame(maxWidth: .infinity)
                }
            }
            .navigationBarHidden(true)
            .sheet(item: $selectedStageForSheet) { stage in
                StagePreviewSheet(
                    stage: stage,
                    stars: store.stars(for: stage),
                    hearts: store.profile.hearts,
                    onStart: {
                        selectedStageForSheet = nil
                        if store.profile.hearts <= 0 {
                            showNoHeartsAlert = true
                        } else {
                            onStartSession(.stage(stage))
                        }
                    }
                )
                .presentationDetents([.medium])
            }
            .alert("红心体力暂时用完啦", isPresented: $showNoHeartsAlert) {
                Button("去错题营回血") {
                    onStartSession(.mistakeCamp)
                }
                Button("免费满血复活") {
                    SoundManager.shared.playCoin()
                    store.refillHeartsFree()
                }
                Button("稍后再说", role: .cancel) {}
            } message: {
                Text("在错题消除营答对题目就能恢复红心，或者现在直接领取墨墨的竹露满血恢复！")
            }
        }
    }

    // MARK: - 顶部状态栏

    private var topStatusBar: some View {
        HStack(spacing: 10) {
            HStack(spacing: 6) {
                Image(systemName: "flame.fill")
                    .foregroundColor(YuwenTheme.apricot)
                Text("\(store.profile.streakDays)天")
                    .font(.system(size: 14, weight: .heavy, design: .rounded))
                    .foregroundColor(YuwenTheme.inkPrimary)
            }
            .padding(.horizontal, 11)
            .padding(.vertical, 7)
            .background(Capsule().fill(Color.white).overlay(Capsule().stroke(YuwenTheme.border, lineWidth: 1.2)))

            HStack(spacing: 5) {
                Image(systemName: "seal.fill")
                    .foregroundColor(YuwenTheme.amber)
                Text("\(store.profile.coins)")
                    .font(.system(size: 14, weight: .heavy, design: .rounded))
                    .foregroundColor(YuwenTheme.inkPrimary)
            }
            .padding(.horizontal, 11)
            .padding(.vertical, 7)
            .background(Capsule().fill(Color.white).overlay(Capsule().stroke(YuwenTheme.border, lineWidth: 1.2)))

            Spacer()

            Button {
                if store.profile.hearts < 5 {
                    SoundManager.shared.playCoin()
                    HapticsManager.shared.tap()
                    store.refillHeartsFree()
                }
            } label: {
                HStack(spacing: 4) {
                    Image(systemName: "heart.fill")
                        .foregroundColor(YuwenTheme.vermilion)
                    Text("\(store.profile.hearts)/5")
                        .font(.system(size: 14, weight: .heavy, design: .rounded))
                        .foregroundColor(YuwenTheme.inkPrimary)
                }
                .padding(.horizontal, 11)
                .padding(.vertical, 7)
                .background(Capsule().fill(Color.white).overlay(Capsule().stroke(YuwenTheme.border, lineWidth: 1.2)))
            }
            .buttonStyle(.plain)
        }
    }

    // MARK: - 1–6 年级横向切换条

    private var gradeSelectorStrip: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(GradeLevel.allCases) { grade in
                    let isSelected = grade == currentGrade
                    Button {
                        SoundManager.shared.playTap()
                        HapticsManager.shared.tap()
                        withAnimation(.spring(response: 0.3, dampingFraction: 0.78)) {
                            store.selectGrade(grade)
                        }
                    } label: {
                        HStack(spacing: 5) {
                            Image(systemName: grade.symbolName)
                                .font(.system(size: 12, weight: .bold))
                            Text(grade.title)
                                .font(.system(size: 14, weight: .bold, design: .rounded))
                        }
                        .foregroundColor(isSelected ? .white : YuwenTheme.inkPrimary)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 9)
                        .background(
                            Capsule()
                                .fill(isSelected ? Color(hex: grade.primaryHex) : Color.white)
                                .overlay(
                                    Capsule().stroke(
                                        isSelected ? Color(hex: grade.deepHex) : YuwenTheme.border,
                                        lineWidth: 1.4
                                    )
                                )
                        )
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.vertical, 2)
        }
    }

    // MARK: - 当前年级岛屿主题横幅

    private var islandHeroCard: some View {
        let stats = store.gradeProgress(for: currentGrade)
        return HStack(spacing: 14) {
            VStack(alignment: .leading, spacing: 6) {
                HStack(spacing: 6) {
                    Text(currentGrade.title)
                        .font(.system(size: 11, weight: .heavy, design: .rounded))
                        .foregroundColor(gradeColor)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 3)
                        .background(Capsule().fill(Color.white))
                    Text("统编版新课标")
                        .font(.system(size: 11, weight: .semibold, design: .rounded))
                        .foregroundColor(.white.opacity(0.9))
                }

                Text(currentGrade.islandName)
                    .font(.system(size: 24, weight: .heavy, design: .serif))
                    .foregroundColor(.white)

                Text(currentGrade.summary)
                    .font(.system(size: 12, weight: .medium, design: .rounded))
                    .foregroundColor(.white.opacity(0.92))

                HStack(spacing: 12) {
                    Label("\(stats.earnedStars)/\(stats.totalStars) 星", systemImage: "star.fill")
                    Label("\(stats.clearedStages)/\(stats.totalStages) 关", systemImage: "flag.checkered")
                }
                .font(.system(size: 12, weight: .bold, design: .rounded))
                .foregroundColor(.white)
                .padding(.top, 2)
            }

            Spacer(minLength: 4)

            PandaMascotView(
                stage: store.profile.petStage,
                headAccessory: store.profile.headAccessory,
                neckAccessory: store.profile.neckAccessory,
                mood: .happy,
                size: 86
            )
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [gradeColor, gradeDeep],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .shadow(color: gradeColor.opacity(0.26), radius: 12, x: 0, y: 6)
        )
    }

    // MARK: - 今日语文打卡目标

    private var dailyGoalCard: some View {
        let done = store.todayProgressCount
        let goal = store.profile.dailyGoal
        let ratio = min(1.0, Double(done) / Double(max(1, goal)))

        return VStack(spacing: 10) {
            HStack {
                HStack(spacing: 6) {
                    Image(systemName: "sun.max.fill")
                        .foregroundColor(YuwenTheme.amber)
                    Text("今日文墨打卡")
                        .font(.system(size: 15, weight: .bold, design: .rounded))
                        .foregroundColor(YuwenTheme.inkPrimary)
                }
                Spacer()
                Text("\(done) / \(goal) 项")
                    .font(.system(size: 13, weight: .heavy, design: .rounded))
                    .foregroundColor(ratio >= 1.0 ? YuwenTheme.bamboo : gradeColor)
            }

            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(YuwenTheme.paperWarm)
                    Capsule()
                        .fill(
                            LinearGradient(
                                colors: [gradeColor, YuwenTheme.gold],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .frame(width: max(12, geo.size.width * ratio))
                }
            }
            .frame(height: 11)

            HStack {
                Text(ratio >= 1.0 ? "太棒了！今日语文目标已圆满达成！" : "再完成 \(max(0, goal - done)) 次答题、练字或背诗就达标啦")
                    .font(.system(size: 12, weight: .medium, design: .rounded))
                    .foregroundColor(YuwenTheme.inkSecondary)
                Spacer()
                if !store.profile.wrongQuestions.isEmpty {
                    Button {
                        onStartSession(.mistakeCamp)
                    } label: {
                        Text("错题(\(store.profile.wrongQuestions.count))")
                            .font(.system(size: 11, weight: .bold, design: .rounded))
                            .foregroundColor(YuwenTheme.vermilion)
                            .padding(.horizontal, 9)
                            .padding(.vertical, 4)
                            .background(Capsule().fill(YuwenTheme.vermilion.opacity(0.12)))
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .paperCard(cornerRadius: 20, padding: 14)
    }

    // MARK: - 蜿蜒单元闯关路线

    private var unitsMapList: some View {
        VStack(spacing: 18) {
            ForEach(currentGrade.units) { unit in
                unitSectionCard(unit)
            }
        }
    }

    private func unitSectionCard(_ unit: YuwenUnit) -> some View {
        VStack(spacing: 14) {
            HStack(spacing: 12) {
                ZStack {
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .fill(Color(hex: currentGrade.softBgHex))
                        .frame(width: 46, height: 46)
                    Image(systemName: unit.icon)
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(gradeColor)
                }

                VStack(alignment: .leading, spacing: 3) {
                    HStack(spacing: 6) {
                        Text("第 \(unit.order) 单元")
                            .font(.system(size: 11, weight: .bold, design: .rounded))
                            .foregroundColor(gradeColor)
                        SealTagView(text: unit.topic.dimension.title, color: Color(hex: unit.topic.dimension.colorHex))
                    }
                    Text(unit.title)
                        .font(.system(size: 17, weight: .heavy, design: .serif))
                        .foregroundColor(YuwenTheme.inkPrimary)
                    Text(unit.subtitle)
                        .font(.system(size: 12, weight: .medium, design: .rounded))
                        .foregroundColor(YuwenTheme.inkSecondary)
                }
                Spacer()
            }

            // 蜿蜒 3 关路径节点
            VStack(spacing: 14) {
                ForEach(Array(unit.stages.enumerated()), id: \.element.id) { idx, stage in
                    let unlocked = store.isStageUnlocked(stage)
                    let earnedStars = store.stars(for: stage)
                    let xOffset: CGFloat = idx == 0 ? -42 : (idx == 1 ? 42 : 0)

                    HStack {
                        Spacer()
                        stageNodeButton(stage: stage, unlocked: unlocked, stars: earnedStars)
                            .offset(x: xOffset)
                        Spacer()
                    }
                }
            }
            .padding(.vertical, 6)
        }
        .paperCard(cornerRadius: 24, padding: 16)
    }

    private func stageNodeButton(stage: AdventureStage, unlocked: Bool, stars: Int) -> some View {
        let fillColor: Color = !unlocked
            ? Color(hex: 0xDCD7CA)
            : (stage.isBoss ? YuwenTheme.vermilion : gradeColor)
        let shadowColor: Color = !unlocked
            ? Color(hex: 0xBDB6A5)
            : (stage.isBoss ? YuwenTheme.vermilionDeep : gradeDeep)

        return Button {
            guard unlocked else {
                SoundManager.shared.playWrong()
                HapticsManager.shared.error()
                return
            }
            SoundManager.shared.playTap()
            HapticsManager.shared.tap()
            selectedStageForSheet = stage
        } label: {
            VStack(spacing: 6) {
                ZStack {
                    Circle()
                        .fill(shadowColor)
                        .frame(width: stage.isBoss ? 76 : 68, height: stage.isBoss ? 76 : 68)
                        .offset(y: 5)
                    Circle()
                        .fill(fillColor)
                        .frame(width: stage.isBoss ? 76 : 68, height: stage.isBoss ? 76 : 68)
                        .overlay(
                            Circle()
                                .stroke(Color.white.opacity(0.6), lineWidth: 3)
                                .padding(4)
                        )

                    if !unlocked {
                        Image(systemName: "lock.fill")
                            .font(.system(size: 22, weight: .bold))
                            .foregroundColor(.white.opacity(0.85))
                    } else if stage.isBoss {
                        Image(systemName: "crown.fill")
                            .font(.system(size: 26, weight: .bold))
                            .foregroundColor(YuwenTheme.gold)
                    } else {
                        Image(systemName: stars > 0 ? "checkmark" : (stage.tier == 1 ? "book.fill" : "sparkles"))
                            .font(.system(size: 23, weight: .heavy))
                            .foregroundColor(.white)
                    }
                }
                .padding(.bottom, 5)

                // 星级显示
                HStack(spacing: 3) {
                    ForEach(1...3, id: \.self) { s in
                        Image(systemName: s <= stars ? "star.fill" : "star")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundColor(s <= stars ? YuwenTheme.gold : Color(hex: 0xCBC4B4))
                    }
                }

                Text(stage.title)
                    .font(.system(size: 13, weight: .bold, design: .rounded))
                    .foregroundColor(unlocked ? YuwenTheme.inkPrimary : YuwenTheme.inkSecondary)
            }
        }
        .buttonStyle(.plain)
    }
}

/// 关卡出发前国风卷轴弹窗
private struct StagePreviewSheet: View {
    let stage: AdventureStage
    let stars: Int
    let hearts: Int
    let onStart: () -> Void

    var body: some View {
        VStack(spacing: 16) {
            Capsule()
                .fill(YuwenTheme.border)
                .frame(width: 42, height: 5)
                .padding(.top, 8)

            HStack(spacing: 12) {
                ZStack {
                    Circle()
                        .fill(Color(hex: stage.grade.softBgHex))
                        .frame(width: 58, height: 58)
                    Image(systemName: stage.isBoss ? "crown.fill" : stage.topic.icon)
                        .font(.system(size: 25, weight: .bold))
                        .foregroundColor(stage.isBoss ? YuwenTheme.vermilion : Color(hex: stage.grade.primaryHex))
                }

                VStack(alignment: .leading, spacing: 4) {
                    SealTagView(text: "\(stage.grade.title) · \(stage.topic.title)", color: Color(hex: stage.grade.primaryHex))
                    Text(stage.title)
                        .font(.system(size: 21, weight: .heavy, design: .serif))
                        .foregroundColor(YuwenTheme.inkPrimary)
                    Text(stage.subtitle)
                        .font(.system(size: 13, weight: .medium, design: .rounded))
                        .foregroundColor(YuwenTheme.inkSecondary)
                }
                Spacer()
            }

            HStack(spacing: 12) {
                infoBadge(icon: "seal.fill", color: YuwenTheme.amber, title: "墨宝奖励", value: "+\(stage.rewardCoins)")
                infoBadge(icon: "sparkles", color: YuwenTheme.wisteria, title: "成长经验", value: "+\(stage.rewardXP)")
                infoBadge(icon: "star.fill", color: YuwenTheme.gold, title: "最高星级", value: "\(stars)/3 星")
            }

            Button(action: onStart) {
                HStack(spacing: 8) {
                    Image(systemName: "play.fill")
                    Text(stars > 0 ? "再次挑战刷新三星" : "开始本关语文冒险")
                }
                .frame(maxWidth: .infinity)
            }
            .buttonStyle(ChunkySealButtonStyle(
                fill: stage.isBoss ? YuwenTheme.vermilion : Color(hex: stage.grade.primaryHex),
                shadow: stage.isBoss ? YuwenTheme.vermilionDeep : Color(hex: stage.grade.deepHex)
            ))

            Spacer()
        }
        .padding(.horizontal, 20)
        .background(YuwenTheme.paperCanvas.ignoresSafeArea())
    }

    private func infoBadge(icon: String, color: Color, title: String, value: String) -> some View {
        VStack(spacing: 4) {
            Image(systemName: icon)
                .foregroundColor(color)
                .font(.system(size: 16, weight: .bold))
            Text(value)
                .font(.system(size: 15, weight: .heavy, design: .rounded))
                .foregroundColor(YuwenTheme.inkPrimary)
            Text(title)
                .font(.system(size: 11, weight: .medium, design: .rounded))
                .foregroundColor(YuwenTheme.inkSecondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .background(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(Color.white)
                .overlay(RoundedRectangle(cornerRadius: 16, style: .continuous).stroke(YuwenTheme.border, lineWidth: 1.2))
        )
    }
}
