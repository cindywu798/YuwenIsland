import Combine
import Foundation
import SwiftUI

struct QuizSummary {
    let passed: Bool
    let stars: Int
    let correctCount: Int
    let totalCount: Int
    let bestCombo: Int
    let coinsEarned: Int
    let xpEarned: Int
    let evolved: Bool
    let outOfHearts: Bool
}

/// 语文闯关、60秒字词快答、飞花令与错题营核心答题控制器
@MainActor
final class QuizSessionViewModel: ObservableObject {
    let mode: QuizSessionMode
    private unowned let store: AppStore

    @Published private(set) var questions: [YuwenQuestion] = []
    @Published private(set) var currentIndex: Int = 0
    @Published var selectedOption: String? = nil
    @Published var hasSubmitted: Bool = false
    @Published var isCurrentCorrect: Bool = false
    @Published var showHint: Bool = false

    @Published private(set) var correctCount: Int = 0
    @Published private(set) var answeredCount: Int = 0
    @Published private(set) var currentCombo: Int = 0
    @Published private(set) var bestCombo: Int = 0

    @Published private(set) var remainingSeconds: Int = 60
    @Published private(set) var summary: QuizSummary? = nil
    @Published var mascotMood: PandaMood = .idle

    private var seenSpeedPrompts: Set<String> = []
    private var timerCancellable: AnyCancellable?

    init(mode: QuizSessionMode, store: AppStore) {
        self.mode = mode
        self.store = store
        setupSession()
    }

    deinit {
        timerCancellable?.cancel()
    }

    var currentQuestion: YuwenQuestion? {
        guard currentIndex < questions.count else { return nil }
        return questions[currentIndex]
    }

    var progressRatio: Double {
        if mode.isTimed {
            return Double(60 - remainingSeconds) / 60.0
        }
        guard !questions.isEmpty else { return 0 }
        return Double(currentIndex + (hasSubmitted ? 1 : 0)) / Double(questions.count)
    }

    var questionProgressText: String {
        if mode.isTimed {
            return "已答对 \(correctCount) 题"
        }
        return "第 \(min(currentIndex + 1, max(1, questions.count))) / \(max(1, questions.count)) 题"
    }

    private func setupSession() {
        switch mode {
        case .stage(let stage):
            questions = QuestionGenerator.generateStageQuestions(
                topic: stage.topic,
                tier: stage.tier,
                count: stage.questionCount
            )
        case .unitPractice(let unit):
            questions = QuestionGenerator.generateStageQuestions(
                topic: unit.topic,
                tier: 2,
                count: 6
            )
        case .feihualing(let keyword):
            questions = QuestionGenerator.generateFeihualingQuestions(keyword: keyword)
        case .mistakeCamp:
            let records = store.profile.wrongQuestions.prefix(8)
            questions = records.map { $0.question }
            if questions.isEmpty {
                questions = QuestionGenerator.generateStageQuestions(
                    topic: store.profile.selectedGrade.units.first?.topic ?? .g1PinyinMagic,
                    tier: 1,
                    count: 5
                )
            }
        case .speedDrill(let grade):
            let first = QuestionGenerator.generateSpeedQuestion(for: grade)
            seenSpeedPrompts.insert(first.prompt)
            questions = [first]
            remainingSeconds = 60
            startSpeedTimer()
        }
    }

    private func startSpeedTimer() {
        timerCancellable?.cancel()
        timerCancellable = Timer.publish(every: 1.0, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                guard let self else { return }
                guard self.summary == nil else { return }
                if self.remainingSeconds > 0 {
                    self.remainingSeconds -= 1
                }
                if self.remainingSeconds <= 0 {
                    self.finishSession(outOfHearts: false)
                }
            }
    }

    func stopTimerAndSpeech() {
        timerCancellable?.cancel()
        SpeechManager.shared.stop()
    }

    func speakCurrentQuestion() {
        guard let q = currentQuestion else { return }
        let text = q.speechText ?? q.prompt
        SpeechManager.shared.speak(text, speed: store.profile.speechSpeed)
    }

    func chooseOption(_ option: String) {
        guard !hasSubmitted else { return }
        SoundManager.shared.playTap()
        HapticsManager.shared.tap()
        selectedOption = option
        if mode.isTimed {
            submitAnswer()
        }
    }

    func toggleHint() {
        SoundManager.shared.playTap()
        HapticsManager.shared.tap()
        showHint = true
        mascotMood = .thinking
    }

    func submitAnswer() {
        guard !hasSubmitted, let question = currentQuestion, let candidate = selectedOption else { return }
        hasSubmitted = true
        answeredCount += 1
        let correct = question.matches(candidate)
        isCurrentCorrect = correct

        let isMistakeCamp: Bool
        if case .mistakeCamp = mode { isMistakeCamp = true } else { isMistakeCamp = false }

        store.recordAnswer(question: question, userAnswer: candidate, isCorrect: correct, isMistakeCamp: isMistakeCamp)

        if correct {
            correctCount += 1
            currentCombo += 1
            bestCombo = max(bestCombo, currentCombo)
            mascotMood = currentCombo >= 3 ? .cheering : .happy
            SoundManager.shared.playCorrect(combo: currentCombo)
            HapticsManager.shared.success()
        } else {
            currentCombo = 0
            mascotMood = .thinking
            SoundManager.shared.playWrong()
            HapticsManager.shared.error()
            if mode.usesHearts {
                store.consumeHeart()
            }
        }

        // 60 秒快答模式自动极速切换下一题
        if mode.isTimed {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.55) { [weak self] in
                guard let self, self.summary == nil else { return }
                self.advanceQuestion()
            }
        } else if mode.usesHearts && store.profile.hearts <= 0 {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.85) { [weak self] in
                guard let self, self.summary == nil else { return }
                self.finishSession(outOfHearts: true)
            }
        }
    }

    func advanceQuestion() {
        SpeechManager.shared.stop()
        if case .speedDrill(let grade) = mode {
            let nextQ = QuestionGenerator.generateSpeedQuestion(for: grade, excludingPrompts: seenSpeedPrompts)
            seenSpeedPrompts.insert(nextQ.prompt)
            questions.append(nextQ)
            currentIndex = questions.count - 1
            resetCurrentState()
            return
        }

        if currentIndex + 1 < questions.count {
            currentIndex += 1
            resetCurrentState()
        } else {
            finishSession(outOfHearts: false)
        }
    }

    private func resetCurrentState() {
        selectedOption = nil
        hasSubmitted = false
        isCurrentCorrect = false
        showHint = false
        mascotMood = .idle
    }

    func finishSession(outOfHearts: Bool) {
        guard summary == nil else { return }
        stopTimerAndSpeech()

        let total = mode.isTimed ? max(1, answeredCount) : max(1, questions.count)
        let accuracy = Double(correctCount) / Double(total)

        switch mode {
        case .stage(let stage):
            let passed = !outOfHearts && accuracy >= 0.55
            let stars: Int
            if !passed {
                stars = 0
            } else if accuracy >= 0.95 {
                stars = 3
            } else if accuracy >= 0.75 {
                stars = 2
            } else {
                stars = 1
            }

            let reward: (coinsEarned: Int, xpEarned: Int, evolved: Bool)
            if passed {
                let bonus = bestCombo >= 4 ? 10 : 0
                reward = store.finishStage(stage, stars: stars, bestCombo: bestCombo, bonusCoins: bonus)
                SoundManager.shared.playVictory()
            } else {
                reward = (5, 10, false)
            }

            summary = QuizSummary(
                passed: passed,
                stars: stars,
                correctCount: correctCount,
                totalCount: total,
                bestCombo: bestCombo,
                coinsEarned: reward.coinsEarned,
                xpEarned: reward.xpEarned,
                evolved: reward.evolved,
                outOfHearts: outOfHearts
            )

        default:
            let reward = store.finishSpecialSession(mode: mode, correctCount: correctCount, bestCombo: bestCombo)
            let stars = accuracy >= 0.9 ? 3 : (accuracy >= 0.65 ? 2 : 1)
            SoundManager.shared.playVictory()
            summary = QuizSummary(
                passed: true,
                stars: stars,
                correctCount: correctCount,
                totalCount: total,
                bestCombo: bestCombo,
                coinsEarned: reward.coinsEarned,
                xpEarned: reward.xpEarned,
                evolved: reward.evolved,
                outOfHearts: false
            )
        }
    }
}
