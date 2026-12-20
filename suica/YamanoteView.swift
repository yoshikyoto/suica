import AVFoundation
import SwiftUI

/// 山手線の発車メロディーを鳴らす画面
struct YamanoteView: View {
    @State private var player = MelodyPlayer()

    var body: some View {
        VStack(spacing: 32) {
            // 看板を押すと恵比寿駅の発車メロディーを鳴らす
            Button {
                player.play("ebisu")
            } label: {
                StationSignView()
            }
            .buttonStyle(.plain)

            HStack(spacing: 32) {
                melodyButton("1", file: "JRE-IKST-010-01")
                melodyButton("2", file: "JRE-IKST-010-02")
            }

            HStack(spacing: 32) {
                controlButton("ドア", icon: "door.left.hand.open") {
                    player.play("door", fileExtension: "m4a")
                }
                controlButton("とめる", icon: "stop.fill") {
                    player.stop()
                }
            }
        }
        .padding(.horizontal, 32)
    }

    private func controlButton(_ title: String, icon: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            VStack(spacing: 4) {
                Image(systemName: icon)
                Text(title)
            }
            .font(.title.bold())
            .frame(width: 120, height: 120)
        }
        .buttonStyle(.bordered)
        .buttonBorderShape(.circle)
    }

    private func melodyButton(_ title: String, file: String) -> some View {
        Button {
            player.play(file)
        } label: {
            // 丸いボタンの中では Label がアイコンだけになるので、音符と数字を自分で並べる
            HStack(spacing: 4) {
                Image(systemName: "music.note")
                Text(title)
            }
            .font(.title.bold())
            .frame(width: 120, height: 120)
        }
        .buttonStyle(.borderedProminent)
        .buttonBorderShape(.circle)
    }
}

/// 同梱した音声 を鳴らす
final class MelodyPlayer {
    private var player: AVAudioPlayer?
    private var playingName: String?

    /// 鳴っている曲は止めてから、指定した曲を頭から鳴らす。同じ曲が鳴っている間は何もしない
    func play(_ name: String, fileExtension: String = "mp3") {
        if name == playingName, player?.isPlaying == true {
            return
        }
        guard let url = Bundle.main.url(forResource: name, withExtension: fileExtension) else {
            print("\(name).\(fileExtension) が見つかりません")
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
            playingName = name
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
