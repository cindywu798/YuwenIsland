import Foundation
import SwiftUI

/// 全局学习进度、国风萌宠养成、练字/背诗/听写打卡与持久化状态中心
@MainActor
final class AppStore: ObservableObject {
    @Published var profile: PlayerProfile
    @Published var soundMuted: Bool {
        didSet { SoundManager.shared.isMuted = soundMuted }
    }
    @Published var hapticsEnabled: Bool {
        didSet { HapticsManager.shared.isEnabled = hapticsEnabled }
    }

    private let storageKey = "YuwenIsland.playerProfile.v1"

    init() {
        self.soundMuted = SoundManager.shared.isMuted
        self.hapticsEnabled = HapticsManager.shared.isEnabled
        if let data = UserDefaults.standard.data(forKey: storageKey),
           let decoded = try? JSONDecoder().decode(PlayerProfile.self, from: data) {
            self.profile = decoded
        } else {
            self.profile = PlayerProfile()
        }
        refreshDailyState()
    }

    // MARK: - 日期与每日刷新

    var todayKey: String {
        Self.dayKey(for: Date())
    }

    var todayProgressCount: Int {
        profile.todayCount(dayKey: todayKey)
    }

    static func dayKey(for date: Date) -> String {
        let formatter = DateFormatter()
        formatter.calendar = Calendar(identifier: .gregorian)
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter.string(from: date)
    }

    func last7DaysStats() -> [(label: String, count: Int, isToday: Bool)] {
        let calendar = Calendar.current
        let today = Date()
        let weekdayNames = ["日", "一", "二", "三", "四", "五", "六"]
        var result: [(String, Int, Bool)] = []
        for offset in stride(from: -6, through: 0, by: 1) {
            guard let date = calendar.date(byAdding: .day, value: offset, to: today) else { continue }
            let key = Self.dayKey(for: date)
            let weekday = calendar.component(.weekday, from: date)
            let label = offset == 0 ? "今天" : "周\(weekdayNames[max(0, min(weekday - 1, 6))])"
            result.append((label, profile.dailyLog[key] ?? 0, offset == 0))
        }
        return result
    }

    func refreshDailyState() {
        let today = todayKey
        if profile.lastHeartRefreshDay != today {
            profile.hearts = 5
            profile.lastHeartRefreshDay = today
            save()
        }
    }

    private func touchStudyStreak(increment: Int = 1) {
        let today = todayKey
        profile.dailyLog[today, default: 0] += increment

        if profile.lastStudyDay != today {
            if let yesterday = Calendar.current.date(byAdding: .day, value: -1, to: Date()),
               Self.dayKey(for: yesterday) == profile.lastStudyDay {
                profile.streakDays += 1
            } else if profile.lastStudyDay.isEmpty {
                profile.streakDays = max(1, profile.streakDays)
            } else {
                profile.streakDays = 1
            }
            profile.lastStudyDay = today
        }
    }

    // MARK: - 引导与基础设置

    func completeOnboarding(nickname: String, grade: GradeLevel) {
        let trimmed = nickname.trimmingCharacters(in: .whitespacesAndNewlines)
        profile.nickname = trimmed.isEmpty ? "小书童" : String(trimmed.prefix(10))
        profile.selectedGrade = grade
        profile.hasCompletedOnboarding = true
        profile.hearts = 5
        profile.lastHeartRefreshDay = todayKey
        save()
    }

    func selectGrade(_ grade: GradeLevel) {
        profile.selectedGrade = grade
        save()
    }

    func updateNickname(_ name: String) {
        let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        profile.nickname = String(trimmed.prefix(10))
        save()
    }

    func updateDailyGoal(_ goal: Int) {
        profile.dailyGoal = max(5, min(goal, 50))
        save()
    }

    func updateSpeechSpeed(_ speed: SpeechSpeedPreset) {
        profile.speechSpeed = speed
        save()
    }

    // MARK: - 关卡解锁与掌握度

    /// 每个单元第 1 关随时开放同步课堂学习，第 2 关与 Boss 试炼依次解锁
    func isStageUnlocked(_ stage: AdventureStage) -> Bool {
        if stage.tier == 1 { return true }
        let prevId = "\(stage.unitId)_s\(stage.tier - 1)"
        return (profile.stageStars[prevId] ?? 0) > 0
    }

    func stars(for stage: AdventureStage) -> Int {
        profile.stageStars[stage.id] ?? 0
    }

    func gradeProgress(for grade: GradeLevel) -> (earnedStars: Int, totalStars: Int, clearedStages: Int, totalStages: Int) {
        let stages = grade.allStages
        let earned = stages.reduce(0) { $0 + (profile.stageStars[$1.id] ?? 0) }
        let cleared = stages.filter { (profile.stageStars[$0.id] ?? 0) > 0 }.count
        return (earned, stages.count * 3, cleared, stages.count)
    }

    // MARK: - 答题与结算记录

    func recordAnswer(question: YuwenQuestion, userAnswer: String, isCorrect: Bool, isMistakeCamp: Bool) {
        profile.totalAnswered += 1
        touchStudyStreak(increment: 1)

        if isCorrect {
            profile.totalCorrect += 1
            profile.gradeCorrectCounts[question.grade.rawValue, default: 0] += 1
            profile.dimensionCorrectCounts[question.topic.dimension.rawValue, default: 0] += 1
            profile.petMood = min(100, profile.petMood + 1)

            if isMistakeCamp {
                if let idx = profile.wrongQuestions.firstIndex(where: { $0.question.prompt == question.prompt }) {
                    profile.wrongQuestions.remove(at: idx)
                    profile.mistakesClearedCount += 1
                }
            }
        } else {
            if let idx = profile.wrongQuestions.firstIndex(where: { $0.question.prompt == question.prompt }) {
                profile.wrongQuestions[idx].wrongAnswer = userAnswer
                profile.wrongQuestions[idx].mistakeCount += 1
                profile.wrongQuestions[idx].createdAt = Date()
            } else {
                let record = WrongQuestionRecord(
                    id: UUID().uuidString,
                    question: question,
                    wrongAnswer: userAnswer,
                    createdAt: Date(),
                    mistakeCount: 1
                )
                profile.wrongQuestions.insert(record, at: 0)
                if profile.wrongQuestions.count > 45 {
                    profile.wrongQuestions = Array(profile.wrongQuestions.prefix(45))
                }
            }
        }
        save()
    }

    func consumeHeart() {
        if profile.hearts > 0 {
            profile.hearts -= 1
            save()
        }
    }

    func refillHeartsFree() {
        profile.hearts = 5
        save()
    }

    func finishStage(_ stage: AdventureStage, stars: Int, bestCombo: Int, bonusCoins: Int) -> (coinsEarned: Int, xpEarned: Int, evolved: Bool) {
        let oldStage = profile.petStage
        let previousStars = profile.stageStars[stage.id] ?? 0
        if stars > previousStars {
            profile.stageStars[stage.id] = stars
        }
        profile.bestCombo = max(profile.bestCombo, bestCombo)

        let isFirstClear = previousStars == 0
        let earnedCoins = (isFirstClear ? stage.rewardCoins : max(10, stage.rewardCoins / 2)) + bonusCoins
        let earnedXP = isFirstClear ? stage.rewardXP : max(15, stage.rewardXP / 2)

        profile.coins += earnedCoins
        profile.xp += earnedXP
        profile.petMood = min(100, profile.petMood + 8)
        if stars == 3 && isFirstClear {
            profile.bambooShootsCount += 1
        }
        save()
        return (earnedCoins, earnedXP, profile.petStage.rawValue > oldStage.rawValue)
    }

    func finishSpecialSession(
        mode: QuizSessionMode,
        correctCount: Int,
        bestCombo: Int
    ) -> (coinsEarned: Int, xpEarned: Int, evolved: Bool) {
        let oldStage = profile.petStage
        profile.bestCombo = max(profile.bestCombo, bestCombo)

        switch mode {
        case .speedDrill:
            profile.bestSpeedScore = max(profile.bestSpeedScore, correctCount)
        case .feihualing:
            profile.bestFeihualingScore = max(profile.bestFeihualingScore, correctCount)
        case .mistakeCamp:
            if correctCount > 0 {
                profile.hearts = min(5, profile.hearts + 1)
            }
        default:
            break
        }

        let coinsEarned = max(8, correctCount * 4)
        let xpEarned = max(12, correctCount * 6)
        profile.coins += coinsEarned
        profile.xp += xpEarned
        profile.petMood = min(100, profile.petMood + 5)
        save()
        return (coinsEarned, xpEarned, profile.petStage.rawValue > oldStage.rawValue)
    }

    // MARK: - 练字 / 背诗 / 听写专项打卡

    func recordCalligraphyPractice(character: String) -> (isFirstTime: Bool, coins: Int, xp: Int) {
        let isFirst = !profile.practicedCharacters.contains(character)
        if isFirst {
            profile.practicedCharacters.append(character)
        }
        let coins = isFirst ? 15 : 6
        let xp = isFirst ? 20 : 8
        profile.coins += coins
        profile.xp += xp
        profile.petMood = min(100, profile.petMood + 4)
        touchStudyStreak(increment: 1)
        save()
        return (isFirst, coins, xp)
    }

    func recordPoemRecited(poemId: String) -> (isFirstTime: Bool, coins: Int, xp: Int) {
        let isFirst = !profile.recitedPoemIds.contains(poemId)
        if isFirst {
            profile.recitedPoemIds.append(poemId)
        }
        let coins = isFirst ? 18 : 8
        let xp = isFirst ? 24 : 10
        profile.coins += coins
        profile.xp += xp
        profile.petMood = min(100, profile.petMood + 5)
        touchStudyStreak(increment: 1)
        save()
        return (isFirst, coins, xp)
    }

    func recordDictationResult(word: DictationWord, isMastered: Bool) {
        touchStudyStreak(increment: 1)
        if isMastered {
            let isFirst = !profile.dictationMasteredIds.contains(word.id)
            if isFirst {
                profile.dictationMasteredIds.append(word.id)
            }
            profile.coins += isFirst ? 12 : 5
            profile.xp += isFirst ? 15 : 6
            profile.petMood = min(100, profile.petMood + 3)
        } else {
            // 听写未掌握自动转入错题消除营的字形辨析题
            let reviewQuestion = YuwenQuestion(
                grade: word.grade,
                topic: word.grade.rawValue <= 2 ? .g2SimilarChars : .g6ConfusableMaster,
                badge: "听写错词巩固",
                prompt: "根据拼音「\(word.pinyin)」（释义：\(word.meaning)），选出书写完全正确的词语：",
                speechText: "\(word.word)，\(word.exampleSentence)",
                options: word.distractorOptions.shuffled(),
                correctAnswer: word.word,
                hint: word.cautionTip,
                explanation: "正确写法为「\(word.word)」。\(word.cautionTip)",
                visualAid: .sentenceClinic(tag: "听写复习", sentence: word.exampleSentence.replacingOccurrences(of: word.word, with: "（   ）"), highlight: word.pinyin)
            )
            recordAnswer(question: reviewQuestion, userAnswer: "听写待巩固", isCorrect: false, isMistakeCamp: false)
            return
        }
        save()
    }

    // MARK: - 小熊猫「墨墨」养成与国风衣橱

    func feedPanda() -> Bool {
        guard profile.bambooShootsCount > 0 else { return false }
        profile.bambooShootsCount -= 1
        profile.xp += 30
        profile.petMood = min(100, profile.petMood + 12)
        save()
        return true
    }

    func buyBambooShoot() -> Bool {
        let price = 20
        guard profile.coins >= price else { return false }
        profile.coins -= price
        profile.bambooShootsCount += 1
        save()
        return true
    }

    func petPanda() {
        profile.petMood = min(100, profile.petMood + 3)
        save()
    }

    func isAccessoryOwned(_ accessory: PandaAccessory) -> Bool {
        if accessory == .noneHead || accessory == .noneNeck { return true }
        return profile.ownedAccessories.contains(accessory.rawValue)
    }

    func isAccessoryEquipped(_ accessory: PandaAccessory) -> Bool {
        switch accessory.slot {
        case .head: return profile.equippedHeadAccessory == accessory.rawValue
        case .neck: return profile.equippedNeckAccessory == accessory.rawValue
        }
    }

    func buyOrEquipAccessory(_ accessory: PandaAccessory) -> Bool {
        if !isAccessoryOwned(accessory) {
            guard profile.coins >= accessory.price else { return false }
            profile.coins -= accessory.price
            profile.ownedAccessories.append(accessory.rawValue)
        }
        switch accessory.slot {
        case .head:
            profile.equippedHeadAccessory = accessory.rawValue
        case .neck:
            profile.equippedNeckAccessory = accessory.rawValue
        }
        profile.petMood = min(100, profile.petMood + 6)
        save()
        return true
    }

    func resetAllProgress() {
        let keepOnboarding = true
        let grade = profile.selectedGrade
        let nick = profile.nickname
        profile = PlayerProfile()
        profile.hasCompletedOnboarding = keepOnboarding
        profile.selectedGrade = grade
        profile.nickname = nick
        profile.lastHeartRefreshDay = todayKey
        save()
    }

    private func save() {
        if let encoded = try? JSONEncoder().encode(profile) {
            UserDefaults.standard.set(encoded, forKey: storageKey)
        }
    }
}
