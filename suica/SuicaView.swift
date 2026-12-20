import SwiftUI

/// Suica をかざしたときの「ピピッ」を鳴らす画面
struct SuicaView: View {
    @State private var sound = GateSound()
    // NFC の読み取りは有料の Apple Developer Program が必要なので無効にしている（README を参照）
    // #if os(iOS)
    // @State private var reader = CardReader()
    // #endif

    var body: some View {
        VStack(spacing: 40) {
            Button {
                sound.play()
            } label: {
                Text("ぴぴ")
                    .font(.system(size: 44, weight: .bold))
                    .frame(width: 180, height: 180)
            }
            .buttonStyle(.borderedProminent)
            .buttonBorderShape(.circle)

            // #if os(iOS)
            // Button("Suica を読み取る", systemImage: "wave.3.right") {
            //     reader.begin {
            //         sound.play()
            //     }
            // }
            // .buttonStyle(.bordered)
            // .disabled(!CardReader.isAvailable)
            // #endif
        }
        .padding()
    }
}

#Preview {
    SuicaView()
}
