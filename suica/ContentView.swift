import SwiftUI
import Playgrounds

struct ContentView: View {
    @State private var sound = GateSound()
    @State private var parameters = GateSound.Parameters()
    #if os(iOS)
    @State private var reader = CardReader()
    #endif

    var body: some View {
        VStack(spacing: 40) {
            Button {
                sound.play(parameters)
            } label: {
                Text("ピピッ")
                    .font(.largeTitle.bold())
                    .frame(width: 180, height: 180)
            }
            .buttonStyle(.borderedProminent)
            .buttonBorderShape(.circle)

            #if os(iOS)
            Button("Suica を読み取る", systemImage: "wave.3.right") {
                reader.begin { [parameters] in
                    sound.play(parameters)
                }
            }
            .buttonStyle(.bordered)
            .disabled(!CardReader.isAvailable)
            #endif

            // 本物の音に近づけるための調整用
            VStack(alignment: .leading, spacing: 16) {
                LabeledSlider(
                    title: "高さ",
                    value: $parameters.frequency,
                    range: 1000...4000,
                    step: 50,
                    format: { "\(Int($0)) Hz" }
                )
                LabeledSlider(
                    title: "ピッの長さ",
                    value: $parameters.beepDuration,
                    range: 0.02...0.2,
                    step: 0.005,
                    format: { "\(Int($0 * 1000)) ms" }
                )
                LabeledSlider(
                    title: "間の長さ",
                    value: $parameters.gapDuration,
                    range: 0.01...0.2,
                    step: 0.005,
                    format: { "\(Int($0 * 1000)) ms" }
                )

                Button("デフォルトに戻す") {
                    parameters = GateSound.Parameters()
                }
                .frame(maxWidth: .infinity)
                .disabled(parameters == GateSound.Parameters())
            }
        }
        .padding()
    }
}

private struct LabeledSlider: View {
    let title: String
    @Binding var value: Double
    let range: ClosedRange<Double>
    let step: Double
    let format: (Double) -> String

    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                Text(title)
                Spacer()
                Text(format(value))
                    .monospacedDigit()
                    .foregroundStyle(.secondary)
            }
            Slider(value: $value, in: range, step: step)
        }
    }
}

#Preview {
    ContentView()
}

#Playground {
    _ = 1 + 2
}
