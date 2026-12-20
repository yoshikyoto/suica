import SwiftUI

/// QR コード決済やタッチ決済で支払ったときの音を鳴らす画面
struct PaymentView: View {
    let title: String
    /// 鳴らす音のファイル名（拡張子を除く）
    let sound: String
    /// ボタンの色。各サービスのブランドカラーにする
    let color: Color
    var fileExtension = "mp3"

    @State private var player = MelodyPlayer()

    var body: some View {
        Button {
            player.play(sound, fileExtension: fileExtension)
        } label: {
            Text(title)
                .font(.largeTitle.bold())
                .multilineTextAlignment(.center)
                .lineLimit(2)
                .minimumScaleFactor(0.5)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .aspectRatio(1, contentMode: .fit)
                .frame(maxWidth: 180, maxHeight: 180)
        }
        .buttonStyle(.borderedProminent)
        .buttonBorderShape(.circle)
        .tint(color)
        .padding()
    }
}

extension Color {
    /// QUICPay の動画に映るカードの紺色
    static let quicPay = Color(red: 0x0A / 255, green: 0x29 / 255, blue: 0x7D / 255)
    /// PayPay の赤
    static let payPay = Color(red: 0xFF / 255, green: 0x00 / 255, blue: 0x33 / 255)
}

#Preview {
    PaymentView(title: "くいっく\nぺい", sound: "quicpay", color: .quicPay)
}
