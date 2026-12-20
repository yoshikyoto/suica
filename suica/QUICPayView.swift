import SwiftUI

/// QUICPay で支払ったときの音を鳴らす画面
struct QUICPayView: View {
    @State private var player = MelodyPlayer()

    var body: some View {
        Button {
            player.play("quicpay")
        } label: {
            Text("QUICPay")
                .font(.largeTitle.bold())
                .frame(width: 180, height: 180)
        }
        .buttonStyle(.borderedProminent)
        .buttonBorderShape(.circle)
        .padding()
    }
}

#Preview {
    QUICPayView()
}
