import AVFoundation
import Foundation

/// 原生中文普通话朗读与报听写语音引擎（基于 AVSpeechSynthesizer，完全离线可用）
@MainActor
final class SpeechManager: NSObject, ObservableObject, AVSpeechSynthesizerDelegate {
    static let shared = SpeechManager()

    @Published private(set) var isSpeaking: Bool = false
    @Published private(set) var activePoemId: String? = nil
    @Published private(set) var activePoemLineIndex: Int? = nil

    private let synthesizer = AVSpeechSynthesizer()
    private var utteranceLineMap: [ObjectIdentifier: Int] = [:]

    private override init() {
        super.init()
        synthesizer.delegate = self
    }

    private func preferredChineseVoice() -> AVSpeechSynthesisVoice? {
        AVSpeechSynthesisVoice(language: "zh-CN")
            ?? AVSpeechSynthesisVoice.speechVoices().first(where: { $0.language.hasPrefix("zh") })
    }

    private func prepareAudioSession() {
        #if os(iOS)
        let session = AVAudioSession.sharedInstance()
        try? session.setCategory(.playback, mode: .spokenAudio, options: [.mixWithOthers, .duckOthers])
        try? session.setActive(true)
        #endif
    }

    /// 朗读单段中文（题目、汉字、拼音词句等）
    func speak(_ text: String, speed: SpeechSpeedPreset = .normal) {
        let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }

        stop()
        prepareAudioSession()

        let utterance = AVSpeechUtterance(string: trimmed)
        utterance.voice = preferredChineseVoice()
        utterance.rate = speed.avRate
        utterance.pitchMultiplier = 1.04
        utterance.volume = 1.0

        isSpeaking = true
        synthesizer.speak(utterance)
    }

    /// 逐句朗读必背古诗词，并同步高亮当前诗句
    func speakPoem(_ poem: PoemEntry, speed: SpeechSpeedPreset = .normal) {
        stop()
        prepareAudioSession()

        activePoemId = poem.id
        activePoemLineIndex = nil
        isSpeaking = true

        let header = AVSpeechUtterance(string: "\(poem.title)，\(poem.dynasty)代，\(poem.author)。")
        header.voice = preferredChineseVoice()
        header.rate = speed.avRate
        header.pitchMultiplier = 1.02
        header.postUtteranceDelay = 0.45
        utteranceLineMap[ObjectIdentifier(header)] = -1
        synthesizer.speak(header)

        for (idx, line) in poem.lines.enumerated() {
            let lineUtterance = AVSpeechUtterance(string: line.text)
            lineUtterance.voice = preferredChineseVoice()
            lineUtterance.rate = max(0.35, speed.avRate - 0.03)
            lineUtterance.pitchMultiplier = 1.02
            lineUtterance.postUtteranceDelay = 0.38
            utteranceLineMap[ObjectIdentifier(lineUtterance)] = idx
            synthesizer.speak(lineUtterance)
        }
    }

    /// 模拟家长/老师语音报听写：慢速读两遍词语 + 播报例句语境
    func speakDictation(_ item: DictationWord, includeExample: Bool = true, speed: SpeechSpeedPreset = .normal) {
        stop()
        prepareAudioSession()
        isSpeaking = true

        let rate = max(0.35, speed.avRate - 0.04)

        let first = AVSpeechUtterance(string: item.word)
        first.voice = preferredChineseVoice()
        first.rate = rate
        first.postUtteranceDelay = 0.65
        synthesizer.speak(first)

        let second = AVSpeechUtterance(string: item.word)
        second.voice = preferredChineseVoice()
        second.rate = rate
        second.postUtteranceDelay = 0.55
        synthesizer.speak(second)

        if includeExample {
            let sentence = AVSpeechUtterance(string: "例句：\(item.exampleSentence)")
            sentence.voice = preferredChineseVoice()
            sentence.rate = speed.avRate
            synthesizer.speak(sentence)
        }
    }

    func stop() {
        if synthesizer.isSpeaking || synthesizer.isPaused {
            synthesizer.stopSpeaking(at: .immediate)
        }
        utteranceLineMap.removeAll()
        isSpeaking = false
        activePoemId = nil
        activePoemLineIndex = nil
    }

    // MARK: - AVSpeechSynthesizerDelegate

    nonisolated func speechSynthesizer(_ synthesizer: AVSpeechSynthesizer, didStart utterance: AVSpeechUtterance) {
        let key = ObjectIdentifier(utterance)
        Task { @MainActor in
            self.isSpeaking = true
            if let idx = self.utteranceLineMap[key] {
                self.activePoemLineIndex = idx >= 0 ? idx : nil
            }
        }
    }

    nonisolated func speechSynthesizer(_ synthesizer: AVSpeechSynthesizer, didFinish utterance: AVSpeechUtterance) {
        let key = ObjectIdentifier(utterance)
        Task { @MainActor in
            self.utteranceLineMap.removeValue(forKey: key)
            if !synthesizer.isSpeaking {
                self.isSpeaking = false
                self.activePoemId = nil
                self.activePoemLineIndex = nil
            }
        }
    }

    nonisolated func speechSynthesizer(_ synthesizer: AVSpeechSynthesizer, didCancel utterance: AVSpeechUtterance) {
        Task { @MainActor in
            self.utteranceLineMap.removeAll()
            self.isSpeaking = false
            self.activePoemId = nil
            self.activePoemLineIndex = nil
        }
    }
}
