import SwiftUI

/// 小熊猫「墨墨」书院养成与国风衣橱
struct PetTabView: View {
    @EnvironmentObject private var store: AppStore

    @State private var mood: PandaMood = .idle
    @State private var speechBubble: String = "书山有路勤为径，今天一起读一首好诗吧！"
    @State private var selectedSlot: PandaAccessorySlot = .head
    @State private var shopNotice: String? = nil

    private let quotes: [String] = [
        "腹有诗书气自华，墨墨最喜欢听你朗读古诗啦！",
        "一撇一捺写端正，你写的字越来越有书法范儿咯！",
        "温故而知新，偶尔去错题营转转收获超大哦！",
        "敏而好学，不耻下问，遇到生字咱们随时查！",
        "哇，被摸摸头好开心！再喂我一根嫩竹笋好不好？"
    ]

    private var stage: PandaStage {
        store.profile.petStage
    }

    private var xpProgressRatio: Double {
        guard let next = stage.nextStage else { return 1.0 }
        let span = max(1, next.requiredXP - stage.requiredXP)
        let current = max(0, store.profile.xp - stage.requiredXP)
        return min(1.0, Double(current) / Double(span))
    }

    var body: some View {
        NavigationStack {
            ZStack {
                PaperBackgroundView(accentHex: 0x2E9E6B)

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 16) {
                        topHeader
                        pandaStageCard
                        bambooFeedCard
                        wardrobeCard
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 10)
                    .padding(.bottom, 28)
                    .frame(maxWidth: 660)
                    .frame(maxWidth: .infinity)
                }
            }
            .navigationBarHidden(true)
        }
    }

    private var topHeader: some View {
        HStack {
            VStack(alignment: .leading, spacing: 3) {
                Text("墨墨小书院")
                    .font(.system(size: 24, weight: .heavy, design: .serif))
                    .foregroundColor(YuwenTheme.inkPrimary)
                Text("点击抚摸小熊猫，喂食嫩竹笋进化升级")
                    .font(.system(size: 12, weight: .medium, design: .rounded))
                    .foregroundColor(YuwenTheme.inkSecondary)
            }
            Spacer()
            HStack(spacing: 5) {
                Image(systemName: "seal.fill")
                    .foregroundColor(YuwenTheme.amber)
                Text("\(store.profile.coins)")
                    .font(.system(size: 15, weight: .heavy, design: .rounded))
                    .foregroundColor(YuwenTheme.inkPrimary)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 7)
            .background(Capsule().fill(Color.white).overlay(Capsule().stroke(YuwenTheme.border, lineWidth: 1.2)))
        }
    }

    private var pandaStageCard: some View {
        VStack(spacing: 14) {
            HStack {
                SealTagView(text: "Lv.\(stage.rawValue + 1) · \(stage.title)", color: YuwenTheme.bamboo)
                Spacer()
                HStack(spacing: 4) {
                    Image(systemName: "heart.fill")
                        .foregroundColor(YuwenTheme.vermilion)
                    Text("心情 \(store.profile.petMood)%")
                        .font(.system(size: 12, weight: .bold, design: .rounded))
                        .foregroundColor(YuwenTheme.inkSecondary)
                }
            }

            // 墨墨诗意对话框
            Text("「\(speechBubble)」")
                .font(.system(size: 13, weight: .semibold, design: .serif))
                .foregroundColor(YuwenTheme.inkPrimary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 14)
                .padding(.vertical, 9)
                .background(
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .fill(YuwenTheme.paperCanvas)
                        .overlay(RoundedRectangle(cornerRadius: 14, style: .continuous).stroke(YuwenTheme.border, lineWidth: 1.2))
                )

            // 点击抚摸小熊猫
            Button {
                SoundManager.shared.playPetHappy()
                HapticsManager.shared.tap()
                store.petPanda()
                speechBubble = quotes.randomElement() ?? stage.motto
                withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                    mood = .cheering
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.4) {
                    withAnimation { mood = .idle }
                }
            } label: {
                PandaMascotView(
                    stage: stage,
                    headAccessory: store.profile.headAccessory,
                    neckAccessory: store.profile.neckAccessory,
                    mood: mood,
                    size: 164
                )
            }
            .buttonStyle(.plain)

            // 进化经验条
            VStack(spacing: 6) {
                HStack {
                    Text("文墨成长值：\(store.profile.xp) XP")
                        .font(.system(size: 13, weight: .bold, design: .rounded))
                        .foregroundColor(YuwenTheme.inkPrimary)
                    Spacer()
                    if let next = stage.nextStage {
                        Text("距「\(next.title)」还差 \(max(0, next.requiredXP - store.profile.xp)) XP")
                            .font(.system(size: 12, weight: .semibold, design: .rounded))
                            .foregroundColor(YuwenTheme.bambooDeep)
                    } else {
                        Text("已达最高文墨大儒境界！")
                            .font(.system(size: 12, weight: .bold, design: .rounded))
                            .foregroundColor(YuwenTheme.vermilion)
                    }
                }

                GeometryReader { geo in
                    ZStack(alignment: .leading) {
                        Capsule().fill(YuwenTheme.paperWarm)
                        Capsule()
                            .fill(LinearGradient(colors: [YuwenTheme.bamboo, YuwenTheme.gold], startPoint: .leading, endPoint: .trailing))
                            .frame(width: max(12, geo.size.width * xpProgressRatio))
                    }
                }
                .frame(height: 11)
            }
        }
        .paperCard(cornerRadius: 24, padding: 16)
    }

    private var bambooFeedCard: some View {
        HStack(spacing: 12) {
            ZStack {
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(Color(hex: 0xEAF7F0))
                    .frame(width: 54, height: 54)
                Image(systemName: "leaf.fill")
                    .font(.system(size: 24, weight: .bold))
                    .foregroundColor(YuwenTheme.bamboo)
            }

            VStack(alignment: .leading, spacing: 3) {
                Text("鲜嫩春竹笋 × \(store.profile.bambooShootsCount)")
                    .font(.system(size: 16, weight: .heavy, design: .rounded))
                    .foregroundColor(YuwenTheme.inkPrimary)
                Text("每喂一根增加 30 成长经验与 12 心情值")
                    .font(.system(size: 12, weight: .medium, design: .rounded))
                    .foregroundColor(YuwenTheme.inkSecondary)
            }

            Spacer()

            VStack(spacing: 6) {
                Button {
                    if store.feedPanda() {
                        SoundManager.shared.playPetHappy()
                        HapticsManager.shared.success()
                        speechBubble = "咔嚓咔嚓！嫩竹笋太香啦，成长值 +30！"
                        withAnimation { mood = .happy }
                        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                            withAnimation { mood = .idle }
                        }
                    } else {
                        SoundManager.shared.playWrong()
                        speechBubble = "竹笋吃完啦，闯关得三星或用墨宝币就能买哦！"
                    }
                } label: {
                    Text("喂食")
                        .font(.system(size: 13, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 7)
                        .background(Capsule().fill(store.profile.bambooShootsCount > 0 ? YuwenTheme.bamboo : Color(hex: 0xCBC4B4)))
                }
                .buttonStyle(.plain)

                Button {
                    if store.buyBambooShoot() {
                        SoundManager.shared.playCoin()
                        HapticsManager.shared.tap()
                        speechBubble = "买到一根新鲜竹笋！快来喂我吧！"
                    } else {
                        SoundManager.shared.playWrong()
                        speechBubble = "墨宝币还差一点点，去背古诗或闯关赚墨宝吧！"
                    }
                } label: {
                    Text("20币买1根")
                        .font(.system(size: 11, weight: .bold, design: .rounded))
                        .foregroundColor(YuwenTheme.amberDeep)
                }
                .buttonStyle(.plain)
            }
        }
        .paperCard(cornerRadius: 22, padding: 14)
    }

    private var wardrobeCard: some View {
        let items = PandaAccessory.allCases.filter { $0.slot == selectedSlot }
        let columns = [GridItem(.flexible(), spacing: 10), GridItem(.flexible(), spacing: 10)]

        return VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("国风文墨衣橱")
                    .font(.system(size: 18, weight: .heavy, design: .serif))
                    .foregroundColor(YuwenTheme.inkPrimary)
                Spacer()
                Picker("部位", selection: $selectedSlot) {
                    Text("头饰").tag(PandaAccessorySlot.head)
                    Text("佩饰").tag(PandaAccessorySlot.neck)
                }
                .pickerStyle(.segmented)
                .frame(width: 130)
            }

            if let notice = shopNotice {
                Text(notice)
                    .font(.system(size: 12, weight: .bold, design: .rounded))
                    .foregroundColor(YuwenTheme.vermilion)
            }

            LazyVGrid(columns: columns, spacing: 10) {
                ForEach(items) { item in
                    let owned = store.isAccessoryOwned(item)
                    let equipped = store.isAccessoryEquipped(item)
                    Button {
                        if store.buyOrEquipAccessory(item) {
                            SoundManager.shared.playCoin()
                            HapticsManager.shared.success()
                            shopNotice = equipped ? "已佩戴「\(item.title)」" : "换上「\(item.title)」啦，是不是特别有书卷气！"
                            speechBubble = "快看我的新装扮「\(item.title)」！"
                            mood = .cheering
                            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                                mood = .idle
                            }
                        } else {
                            SoundManager.shared.playWrong()
                            HapticsManager.shared.error()
                            shopNotice = "墨宝币不足（需要 \(item.price) 墨宝币），去闯关练字赚墨宝吧！"
                        }
                    } label: {
                        VStack(spacing: 8) {
                            Image(systemName: item.icon)
                                .font(.system(size: 24, weight: .bold))
                                .foregroundColor(equipped ? .white : YuwenTheme.vermilion)
                            Text(item.title)
                                .font(.system(size: 14, weight: .bold, design: .rounded))
                                .foregroundColor(equipped ? .white : YuwenTheme.inkPrimary)
                            Text(equipped ? "已佩戴" : (owned ? "点击穿戴" : "\(item.price) 墨宝币"))
                                .font(.system(size: 11, weight: .bold, design: .rounded))
                                .foregroundColor(equipped ? .white.opacity(0.9) : (owned ? YuwenTheme.bambooDeep : YuwenTheme.amberDeep))
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(
                            RoundedRectangle(cornerRadius: 16, style: .continuous)
                                .fill(equipped ? YuwenTheme.vermilion : YuwenTheme.paperCanvas)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                                        .stroke(equipped ? YuwenTheme.vermilionDeep : YuwenTheme.border, lineWidth: 1.4)
                                )
                        )
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .paperCard(cornerRadius: 24, padding: 16)
    }
}
