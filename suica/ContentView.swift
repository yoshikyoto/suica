import SwiftUI
import Playgrounds

struct ContentView: View {
    var body: some View {
        TabView {
            Tab("山手線", systemImage: "tram.fill") {
                YamanoteView()
            }
            Tab("Suica", systemImage: "wave.3.right") {
                SuicaView()
            }
            Tab("クレカ", systemImage: "creditcard.fill") {
                ScrollView {
                    VStack {
                        PaymentView(title: "くいっく\nぺい", sound: "quicpay", color: .quicPay)
                        PaymentView(title: "たんとん\niD", sound: "id", color: .yellow, fileExtension: "m4a")
                            .foregroundStyle(.black)
                    }
                    .frame(maxWidth: .infinity)
                }
                .defaultScrollAnchor(.center)
            }
            Tab("PayPay", systemImage: "qrcode") {
                PaymentView(title: "ぺいぺい", sound: "paypay", color: .payPay)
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
