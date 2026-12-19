import SwiftUI

/// 语文成长档案：五大语文素养进度、近 7 天学习柱状图、1–6 年级掌握度、12 枚国风勋章与家长设置
struct ProfileTabView: View {
    @EnvironmentObject private var store: AppStore

    @State private var editingNickname: Bool = false
    @State private var draftNickname: String = ""
    @State private var showResetConfirm: Bool = false

    var body: some View {
        NavigationStack {
            ZStack {
                PaperBackgroundView(accentHex: store.profile.selectedGrade.primaryHex)

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 16) {
                        studentProfileHeader
                        overviewMetricsGrid
                        literacyDimensionsCard
                        weeklyChartCard
                        gradeMasteryCard
                        achievementsWallCard
                        parentSettingsCard
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 10)
                    .padding(.bottom, 30)
                    .frame(maxWidth: 660)
                    .frame(maxWidth: .infinity)
                }
            }
            .navigationBarHidden(true)
            .alert("修改小书童昵称", isPresented: $editingNickname) {
                TextField("请输入昵称", text: $draftNickname)
                Button("保存") {
                    store.updateNickname(draftNickname)
                }
                Button("取消", role: .cancel) {}
            }
            .alert("确认重置全部学习记录？", isPresented: $showResetConfirm) {
                Button("确认重置", role: .destructive) {
                    store.resetAllProgress()
                }
                Button("取消", role: .cancel) {}
            } message: {
                Text("将清空关卡星级、练字/背诗/听写打卡、墨宝币与错题本，无法撤销。")
            }
        }
    }

    // MARK: - 档案头卡

    private var studentProfileHeader: some View {
        HStack(spacing: 14) {
            PandaMascotView(
                stage: store.profile.petStage,
                headAccessory: store.profile.headAccessory,
                neckAccessory: store.profile.neckAccessory,
                mood: .happy,
                size: 76
            )

            VStack(alignment: .leading, spacing: 5) {
                HStack(spacing: 8) {
                    Text(store.profile.nickname)
                        .font(.system(size: 21, weight: .heavy, design: .serif))
                        .foregroundColor(YuwenTheme.inkPrimary)
                    Button {
                        draftNickname = store.profile.nickname
                        editingNickname = true
                    } label: {
                        Image(systemName: "pencil.circle.fill")
                            .foregroundColor(YuwenTheme.inkSecondary)
                    }
                    .buttonStyle(.plain)
                }

                HStack(spacing: 6) {
                    SealTagView(text: "\(store.profile.selectedGrade.title) · \(store.profile.selectedGrade.islandName)", color: Color(hex: store.profile.selectedGrade.primaryHex))
                    SealTagView(text: store.profile.petStage.title, color: YuwenTheme.bamboo)
                }
            }
            Spacer()
        }
        .paperCard(cornerRadius: 24, padding: 15)
    }

    // MARK: - 核心统计四宫格

    private var overviewMetricsGrid: some View {
        let cols = [GridItem(.flexible(), spacing: 10), GridItem(.flexible(), spacing: 10)]
        return LazyVGrid(columns: cols, spacing: 10) {
            metricTile(icon: "star.fill", color: YuwenTheme.gold, value: "\(store.profile.totalStarsEarned)", title: "累计关卡金星")
            metricTile(icon: "checkmark.seal.fill", color: YuwenTheme.bamboo, value: "\(store.profile.accuracyRate)%", title: "答题平均正确率")
            metricTile(icon: "pencil.tip", color: YuwenTheme.apricot, value: "\(store.profile.practicedCharacters.count) 字", title: "田字格描红打卡")
            metricTile(icon: "scroll.fill", color: YuwenTheme.vermilion, value: "\(store.profile.recitedPoemIds.count) 首 · \(store.profile.dictationMasteredIds.count) 词", title: "背诗与听写掌握")
        }
    }

    private func metricTile(icon: String, color: Color, value: String, title: String) -> some View {
        HStack(spacing: 10) {
            ZStack {
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .fill(color.opacity(0.14))
                    .frame(width: 40, height: 40)
                Image(systemName: icon)
                    .font(.system(size: 18, weight: .bold))
                    .foregroundColor(color)
            }
            VStack(alignment: .leading, spacing: 2) {
                Text(value)
                    .font(.system(size: 16, weight: .heavy, design: .rounded))
                    .foregroundColor(YuwenTheme.inkPrimary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
                Text(title)
                    .font(.system(size: 11, weight: .semibold, design: .rounded))
                    .foregroundColor(YuwenTheme.inkSecondary)
            }
            Spacer(minLength: 0)
        }
        .paperCard(cornerRadius: 18, padding: 12)
    }

    // MARK: - 五大语文核心素养进度

    private var literacyDimensionsCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("五大语文核心素养")
                .font(.system(size: 17, weight: .heavy, design: .serif))
                .foregroundColor(YuwenTheme.inkPrimary)

            ForEach(LiteracyDimension.allCases) { dim in
                let score = store.profile.dimensionScore(for: dim)
                let ratio = min(1.0, Double(score) / 25.0)
                VStack(spacing: 5) {
                    HStack {
                        Label(dim.title, systemImage: dim.icon)
                            .font(.system(size: 13, weight: .bold, design: .rounded))
                            .foregroundColor(YuwenTheme.inkPrimary)
                        Spacer()
                        Text("素养值 \(score)")
                            .font(.system(size: 12, weight: .heavy, design: .rounded))
                            .foregroundColor(Color(hex: dim.colorHex))
                    }
                    GeometryReader { geo in
                        ZStack(alignment: .leading) {
                            Capsule().fill(YuwenTheme.paperWarm)
                            Capsule()
                                .fill(Color(hex: dim.colorHex))
                                .frame(width: max(8, geo.size.width * ratio))
                        }
                    }
                    .frame(height: 9)
                }
            }
        }
        .paperCard(cornerRadius: 22, padding: 16)
    }

    // MARK: - 近 7 天学习柱状图

    private var weeklyChartCard: some View {
        let stats = store.last7DaysStats()
        let maxCount = max(store.profile.dailyGoal, stats.map { $0.count }.max() ?? 10)

        return VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("近 7 天学习轨迹")
                    .font(.system(size: 17, weight: .heavy, design: .serif))
                    .foregroundColor(YuwenTheme.inkPrimary)
                Spacer()
                Text("连续打卡 \(store.profile.streakDays) 天")
                    .font(.system(size: 12, weight: .bold, design: .rounded))
                    .foregroundColor(YuwenTheme.apricot)
            }

            HStack(alignment: .bottom, spacing: 10) {
                ForEach(Array(stats.enumerated()), id: \.offset) { _, item in
                    let heightRatio = CGFloat(item.count) / CGFloat(max(1, maxCount))
                    VStack(spacing: 6) {
                        Text("\(item.count)")
                            .font(.system(size: 11, weight: .bold, design: .rounded))
                            .foregroundColor(item.isToday ? YuwenTheme.vermilion : YuwenTheme.inkSecondary)

                        RoundedRectangle(cornerRadius: 8, style: .continuous)
                            .fill(item.isToday ? YuwenTheme.vermilion : YuwenTheme.bamboo.opacity(0.72))
                            .frame(height: max(8, 86 * heightRatio))

                        Text(item.label)
                            .font(.system(size: 11, weight: .semibold, design: .rounded))
                            .foregroundColor(item.isToday ? YuwenTheme.inkPrimary : YuwenTheme.inkSecondary)
                    }
                    .frame(maxWidth: .infinity)
                }
            }
            .frame(height: 128, alignment: .bottom)
        }
        .paperCard(cornerRadius: 22, padding: 16)
    }

    // MARK: - 1–6 年级掌握度

    private var gradeMasteryCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("1–6 年级岛屿探索进度")
                .font(.system(size: 17, weight: .heavy, design: .serif))
                .foregroundColor(YuwenTheme.inkPrimary)

            ForEach(GradeLevel.allCases) { grade in
                let p = store.gradeProgress(for: grade)
                let ratio = Double(p.earnedStars) / Double(max(1, p.totalStars))
                VStack(spacing: 4) {
                    HStack {
                        Text("\(grade.title) · \(grade.islandName)")
                            .font(.system(size: 13, weight: .bold, design: .rounded))
                            .foregroundColor(YuwenTheme.inkPrimary)
                        Spacer()
                        Text("\(p.earnedStars)/\(p.totalStars) ★")
                            .font(.system(size: 12, weight: .heavy, design: .rounded))
                            .foregroundColor(Color(hex: grade.primaryHex))
                    }
                    GeometryReader { geo in
                        ZStack(alignment: .leading) {
                            Capsule().fill(YuwenTheme.paperWarm)
                            Capsule()
                                .fill(Color(hex: grade.primaryHex))
                                .frame(width: max(6, geo.size.width * ratio))
                        }
                    }
                    .frame(height: 8)
                }
            }
        }
        .paperCard(cornerRadius: 22, padding: 16)
    }

    // MARK: - 12 枚国风荣誉勋章墙

    private var achievementsWallCard: some View {
        let badges = store.profile.achievements()
        let unlockedCount = badges.filter { $0.unlocked }.count
        let columns = [GridItem(.flexible(), spacing: 10), GridItem(.flexible(), spacing: 10)]

        return VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("文墨荣誉印章墙")
                    .font(.system(size: 17, weight: .heavy, design: .serif))
                    .foregroundColor(YuwenTheme.inkPrimary)
                Spacer()
                SealTagView(text: "已点亮 \(unlockedCount)/\(badges.count)", color: YuwenTheme.vermilion)
            }

            LazyVGrid(columns: columns, spacing: 10) {
                ForEach(badges) { badge in
                    HStack(spacing: 10) {
                        ZStack {
                            Circle()
                                .fill(badge.unlocked ? Color(hex: badge.colorHex) : YuwenTheme.paperWarm)
                                .frame(width: 38, height: 38)
                            Image(systemName: badge.icon)
                                .font(.system(size: 16, weight: .bold))
                                .foregroundColor(badge.unlocked ? .white : Color(hex: 0xB5ADA0))
                        }
                        VStack(alignment: .leading, spacing: 2) {
                            Text(badge.title)
                                .font(.system(size: 13, weight: .heavy, design: .rounded))
                                .foregroundColor(badge.unlocked ? YuwenTheme.inkPrimary : YuwenTheme.inkSecondary)
                            Text(badge.subtitle)
                                .font(.system(size: 10, weight: .medium, design: .rounded))
                                .foregroundColor(YuwenTheme.inkSecondary)
                                .lineLimit(2)
                            Text(badge.unlocked ? "已达成 ✓" : badge.progressText)
                                .font(.system(size: 10, weight: .bold, design: .rounded))
                                .foregroundColor(badge.unlocked ? YuwenTheme.bamboo : Color(hex: badge.colorHex))
                        }
                        Spacer(minLength: 0)
                    }
                    .padding(10)
                    .background(
                        RoundedRectangle(cornerRadius: 15, style: .continuous)
                            .fill(badge.unlocked ? Color(hex: badge.colorHex).opacity(0.08) : YuwenTheme.paperCanvas)
                            .overlay(
                                RoundedRectangle(cornerRadius: 15, style: .continuous)
                                    .stroke(badge.unlocked ? Color(hex: badge.colorHex).opacity(0.35) : YuwenTheme.border, lineWidth: 1.2)
                            )
                    )
                }
            }
        }
        .paperCard(cornerRadius: 22, padding: 16)
    }

    // MARK: - 家长与学习设置

    private var parentSettingsCard: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("学习与家长设置")
                .font(.system(size: 17, weight: .heavy, design: .serif))
                .foregroundColor(YuwenTheme.inkPrimary)

            Toggle(isOn: Binding(
                get: { !store.soundMuted },
                set: { store.soundMuted = !$0 }
            )) {
                Label("古筝五声音效", systemImage: "music.note")
                    .font(.system(size: 14, weight: .semibold, design: .rounded))
            }
            .tint(YuwenTheme.bamboo)

            Toggle(isOn: $store.hapticsEnabled) {
                Label("按键震动触感", systemImage: "iphone.radiowaves.left.and.right")
                    .font(.system(size: 14, weight: .semibold, design: .rounded))
            }
            .tint(YuwenTheme.bamboo)

            VStack(alignment: .leading, spacing: 6) {
                Label("普通话朗读与听写语速", systemImage: "speaker.wave.2.fill")
                    .font(.system(size: 14, weight: .semibold, design: .rounded))
                Picker("朗读语速", selection: Binding(
                    get: { store.profile.speechSpeed },
                    set: { store.updateSpeechSpeed($0) }
                )) {
                    ForEach(SpeechSpeedPreset.allCases) { preset in
                        Text(preset.title).tag(preset)
                    }
                }
                .pickerStyle(.segmented)
            }

            Stepper(
                value: Binding(
                    get: { store.profile.dailyGoal },
                    set: { store.updateDailyGoal($0) }
                ),
                in: 5...30,
                step: 5
            ) {
                Label("每日目标：\(store.profile.dailyGoal) 项学习任务", systemImage: "target")
                    .font(.system(size: 14, weight: .semibold, design: .rounded))
            }

            Divider()

            Button(role: .destructive) {
                showResetConfirm = true
            } label: {
                Label("重置全部学习进度", systemImage: "arrow.counterclockwise")
                    .font(.system(size: 14, weight: .bold, design: .rounded))
                    .foregroundColor(YuwenTheme.vermilion)
            }
        }
        .paperCard(cornerRadius: 22, padding: 16)
    }
}
