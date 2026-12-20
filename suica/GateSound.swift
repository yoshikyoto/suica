import AVFoundation

/// 改札機の「ピピッ」（チャージ残高で通るときの音）を鳴らす
final class GateSound {
    struct Parameters: Equatable {
        /// 音の高さ（Hz）
        var frequency: Double = 3000
        /// 1回の「ピッ」の長さ（秒）
        var beepDuration: Double = 0.08
        /// 2回の「ピッ」の間の無音の長さ（秒）
        var gapDuration: Double = 0.05
        var volume: Float = 0.8
    }

    private let engine = AVAudioEngine()
    private let player = AVAudioPlayerNode()
    private let format = AVAudioFormat(standardFormatWithSampleRate: 44100, channels: 1)!
    /// JR東日本のサイトから取得した本物の音
    private let recordingPlayer = Bundle.main.url(forResource: "suica", withExtension: "wav")
        .flatMap { try? AVAudioPlayer(contentsOf: $0) }

    init() {
        engine.attach(player)
        engine.connect(player, to: engine.mainMixerNode, format: format)
        recordingPlayer?.prepareToPlay()
    }

    /// 合成した音を鳴らす
    func play(_ parameters: Parameters = .init()) {
        do {
            try activateAudioSession()
            if !engine.isRunning {
                try engine.start()
            }
        } catch {
            print("音を鳴らせませんでした: \(error)")
            return
        }

        player.stop()
        player.scheduleBuffer(makeBuffer(parameters))
        player.play()
    }

    /// 本物の音を鳴らす
    func playRecording() {
        guard let recordingPlayer else {
            print("suica.wav が見つかりません")
            return
        }
        do {
            try activateAudioSession()
        } catch {
            print("音を鳴らせませんでした: \(error)")
            return
        }
        recordingPlayer.currentTime = 0
        recordingPlayer.play()
    }

    private func activateAudioSession() throws {
        #if !os(macOS)
        // マナーモードでも鳴らす
        try AVAudioSession.sharedInstance().setCategory(.playback)
        try AVAudioSession.sharedInstance().setActive(true)
        #endif
    }

    /// 正弦波の「ピッ」を、無音をはさんで2回並べた波形を作る
    private func makeBuffer(_ parameters: Parameters) -> AVAudioPCMBuffer {
        let sampleRate = format.sampleRate
        let beepFrames = Int(parameters.beepDuration * sampleRate)
        let gapFrames = Int(parameters.gapDuration * sampleRate)
        let totalFrames = beepFrames * 2 + gapFrames
        // 音の出だしと終わりで「プツッ」というノイズが出ないよう、3ミリ秒かけて音量を上げ下げする
        let fadeFrames = Double(0.003 * sampleRate)

        let buffer = AVAudioPCMBuffer(pcmFormat: format, frameCapacity: AVAudioFrameCount(totalFrames))!
        buffer.frameLength = AVAudioFrameCount(totalFrames)
        let samples = buffer.floatChannelData![0]

        for frame in 0..<totalFrames {
            let positionInBeep: Int
            if frame < beepFrames {
                positionInBeep = frame
            } else if frame >= beepFrames + gapFrames {
                positionInBeep = frame - beepFrames - gapFrames
            } else {
                samples[frame] = 0
                continue
            }

            let distanceFromEdge = Double(min(positionInBeep, beepFrames - 1 - positionInBeep))
            let envelope = min(1, distanceFromEdge / fadeFrames)
            let wave = sin(2 * Double.pi * parameters.frequency * Double(frame) / sampleRate)
            samples[frame] = parameters.volume * Float(envelope * wave)
        }
        return buffer
    }
}
