import SwiftUI
import Playgrounds

struct ContentView: View {
    var body: some View {
        TabView {
            Tab("Suica", systemImage: "wave.3.right") {
                SuicaView()
            }
            Tab("山手線", systemImage: "tram.fill") {
                YamanoteView()
            }
            Tab("QUICPay", systemImage: "creditcard.fill") {
                PaymentView(title: "QUICPay", sound: "quicpay", color: .quicPay)
            }
            Tab("PayPay", systemImage: "qrcode") {
                PaymentView(title: "PayPay", sound: "paypay", color: .payPay)
            }
        }
    }
}

#Preview {
    ContentView()
}

#Playground {
    _ = 1 + 2
}
