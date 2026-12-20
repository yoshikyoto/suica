import AVFoundation
import SwiftUI

/// 山手線の発車メロディーを鳴らす画面
struct YamanoteView: View {
    @State private var player = MelodyPlayer()

    var body: some View {
        VStack(spacing: 32) {
            StationSignView()

            melodyButton("メロディー 1", file: "JRE-IKST-010-01")
            melodyButton("メロディー 2", file: "JRE-IKST-010-02")
            melodyButton("えびす", file: "ebisu")

            Button {
                player.stop()
            } label: {
                Label("とめる", systemImage: "stop.fill")
                    .font(.title.bold())
                    .frame(maxWidth: .infinity, minHeight: 100)
            }
            .buttonStyle(.bordered)
            .buttonBorderShape(.roundedRectangle(radius: 24))
        }
        .padding(.horizontal, 32)
    }

    private func melodyButton(_ title: String, file: String) -> some View {
        Button {
            player.play(file)
        } label: {
            Label(title, systemImage: "music.note")
                .font(.title.bold())
                .frame(maxWidth: .infinity, minHeight: 100)
        }
        .buttonStyle(.borderedProminent)
        .buttonBorderShape(.roundedRectangle(radius: 24))
    }
}

/// 同梱した mp3 を鳴らす
final class MelodyPlayer {
    private var player: AVAudioPlayer?

    /// 鳴っている曲は止めてから、指定した曲を頭から鳴らす
    func play(_ name: String) {
        guard let url = Bundle.main.url(forResource: name, withExtension: "mp3") else {
            print("\(name).mp3 が見つかりません")
            return
        }
        do {
            #if !os(macOS)
            // マナーモードでも鳴らす
            try AVAudioSession.sharedInstance().setCategory(.playback)
            try AVAudioSession.sharedInstance().setActive(true)
            #endif
            player?.stop()
            player = try AVAudioPlayer(contentsOf: url)
            player?.play()
        } catch {
            print("音を鳴らせませんでした: \(error)")
        }
    }

    func stop() {
        player?.stop()
    }
}

#Preview {
    YamanoteView()
}
