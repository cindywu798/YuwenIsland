import AVFoundation
import Foundation

/// 国风五声音阶（宫商角徵羽）程序化音频合成器，零外部音频依赖
final class SoundManager {
    static let shared = SoundManager()

    var isMuted: Bool {
        get { UserDefaults.standard.bool(forKey: "YuwenIsland.soundMuted") }
        set { UserDefaults.standard.set(newValue, forKey: "YuwenIsland.soundMuted") }
    }

    private let engine = AVAudioEngine()
    private let playerNodes: [AVAudioPlayerNode]
    private var nextNodeIndex = 0
    private let audioFormat: AVAudioFormat
    private var isEngineConfigured = false

    private init() {
        self.audioFormat = AVAudioFormat(standardFormatWithSampleRate: 44_100, channels: 1)!
        self.playerNodes = (0..<6).map { _ in AVAudioPlayerNode() }
        configureEngineIfNeeded()
    }

    private func configureEngineIfNeeded() {
        guard !isEngineConfigured else { return }

        #if os(iOS)
        let session = AVAudioSession.sharedInstance()
        try? session.setCategory(.playback, mode: .default, options: [.mixWithOthers])
        try? session.setActive(true)
        #endif

        for node in playerNodes {
            engine.attach(node)
            engine.connect(node, to: engine.mainMixerNode, format: audioFormat)
        }

        engine.prepare()
        do {
            try engine.start()
            isEngineConfigured = true
        } catch {
            isEngineConfigured = false
        }
    }

    private func ensureRunning() -> Bool {
        guard !isMuted else { return false }
        if !isEngineConfigured {
            configureEngineIfNeeded()
        }
        if !engine.isRunning {
            try? engine.start()
        }
        return engine.isRunning
    }

    private func playPluck(
        startFreq: Double,
        endFreq: Double,
        duration: Double,
        volume: Float = 0.22,
        harmonicMix: Double = 0.28
    ) {
        guard ensureRunning() else { return }

        let sampleRate = audioFormat.sampleRate
        let frameCount = AVAudioFrameCount(max(1, Int(sampleRate * duration)))
        guard let buffer = AVAudioPCMBuffer(pcmFormat: audioFormat, frameCapacity: frameCount),
              let channelData = buffer.floatChannelData?[0] else {
            return
        }
        buffer.frameLength = frameCount

        var phase: Double = 0.0
        for i in 0..<Int(frameCount) {
            let t = Double(i) / Double(frameCount)
            let freq = startFreq + (endFreq - startFreq) * t
            phase += (2.0 * Double.pi * freq) / sampleRate

            let attack = min(1.0, t * 32.0)
            let decay = pow(1.0 - t, 2.2)
            let env = attack * decay

            let fundamental = sin(phase)
            let second = sin(phase * 2.0) * harmonicMix
            let third = sin(phase * 3.0) * (harmonicMix * 0.35)
            channelData[i] = Float((fundamental + second + third) * env) * volume
        }

        let node = playerNodes[nextNodeIndex]
        nextNodeIndex = (nextNodeIndex + 1) % playerNodes.count
        node.scheduleBuffer(buffer, at: nil, options: [], completionHandler: nil)
        if !node.isPlaying {
            node.play()
        }
    }

    /// 温润木鱼/竹简点按声
    func playTap() {
        playPluck(startFreq: 523.25, endFreq: 587.33, duration: 0.06, volume: 0.16, harmonicMix: 0.15)
    }

    /// 答对古筝清扬五声音（随连击音高上扬）
    func playCorrect(combo: Int = 1) {
        let pentatonic: [Double] = [523.25, 587.33, 659.25, 783.99, 880.0, 1046.5]
        let idx = min(max(combo - 1, 0), pentatonic.count - 2)
        let f1 = pentatonic[idx]
        let f2 = pentatonic[idx + 1]
        playPluck(startFreq: f1, endFreq: f1 * 1.005, duration: 0.14, volume: 0.22, harmonicMix: 0.30)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.07) { [weak self] in
            self?.playPluck(startFreq: f2, endFreq: f2 * 1.008, duration: 0.22, volume: 0.25, harmonicMix: 0.32)
        }
    }

    /// 温和提示音（答错不刺耳）
    func playWrong() {
        playPluck(startFreq: 329.63, endFreq: 261.63, duration: 0.18, volume: 0.18, harmonicMix: 0.12)
    }

    /// 通关雅乐五声琶音（C-D-E-G-A-C）
    func playVictory() {
        let notes: [Double] = [523.25, 587.33, 659.25, 783.99, 1046.5]
        for (idx, freq) in notes.enumerated() {
            DispatchQueue.main.asyncAfter(deadline: .now() + Double(idx) * 0.085) { [weak self] in
                self?.playPluck(startFreq: freq, endFreq: freq * 1.004, duration: 0.28, volume: 0.24, harmonicMix: 0.32)
            }
        }
    }

    /// 墨宝币入账或练字盖章声
    func playCoin() {
        playPluck(startFreq: 783.99, endFreq: 880.0, duration: 0.10, volume: 0.20, harmonicMix: 0.30)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.07) { [weak self] in
            self?.playPluck(startFreq: 1046.5, endFreq: 1174.66, duration: 0.18, volume: 0.22, harmonicMix: 0.30)
        }
    }

    /// 小熊猫墨墨开心欢呼声
    func playPetHappy() {
        playPluck(startFreq: 659.25, endFreq: 880.0, duration: 0.10, volume: 0.20, harmonicMix: 0.24)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.08) { [weak self] in
            self?.playPluck(startFreq: 783.99, endFreq: 1046.5, duration: 0.14, volume: 0.22, harmonicMix: 0.26)
        }
    }
}
