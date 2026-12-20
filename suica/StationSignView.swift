import SwiftUI

/// JR 恵比寿駅の駅名標を模した看板
struct StationSignView: View {
    var body: some View {
        VStack(spacing: 0) {
            Text("えびす")
                .font(.system(size: 46, weight: .heavy))
                .frame(maxWidth: .infinity, minHeight: 64)
                .overlay(alignment: .leading) {
                    StationNumberBadge(code: "EBS", number: "21", size: 46)
                }
                .overlay(alignment: .bottomTrailing) {
                    MelodyMark()
                }
                .padding(.horizontal, 14)
                .padding(.top, 10)
                .padding(.bottom, 8)

            Rectangle()
                .fill(Color.yamanote)
                .frame(height: 16)

            HStack(alignment: .center) {
                neighbor("しぶや", number: "20", alignment: .leading)
                Spacer()
                neighbor("めぐろ", number: "22", alignment: .trailing)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
        }
        .foregroundStyle(.black)
        .background(
            RoundedRectangle(cornerRadius: 6)
                .fill(.white)
                .stroke(Color(white: 0.75), lineWidth: 1)
        )
        .lineLimit(1)
        .minimumScaleFactor(0.5)
    }

    /// 隣の駅。左右で番号と駅名の並びを入れ替える
    private func neighbor(
        _ name: String, number: String, alignment: HorizontalAlignment
    ) -> some View {
        let label = Text(name)
            .font(.system(size: 26, weight: .bold))
        let badge = StationNumberBadge(code: nil, number: number, size: 32)
        return HStack(spacing: 6) {
            if alignment == .leading {
                badge
                label
            } else {
                label
                badge
            }
        }
    }
}

/// 音符を四角で囲った印。看板を押すと発車メロディーが鳴ることを示す
private struct MelodyMark: View {
    var body: some View {
        Image(systemName: "music.note")
            .font(.system(size: 13, weight: .bold))
            .frame(width: 22, height: 22)
            .overlay(Rectangle().stroke(.black, lineWidth: 1.5))
    }
}

/// 駅ナンバリングの四角。山手線の色の枠に「JY」と番号を入れ、上にスリーレターコードを載せる
private struct StationNumberBadge: View {
    let code: String?
    let number: String
    let size: CGFloat

    var body: some View {
        VStack(spacing: 0) {
            if let code {
                Text(code)
                    .font(.system(size: size * 0.26, weight: .heavy))
                    .foregroundStyle(.white)
                    .padding(.vertical, 1)
            }
            VStack(spacing: -size * 0.06) {
                Text("JY")
                    .font(.system(size: size * 0.28, weight: .heavy))
                Text(number)
                    .font(.system(size: size * 0.42, weight: .heavy))
            }
            .foregroundStyle(.black)
            .frame(width: size, height: size)
            .background(.white)
            .clipShape(RoundedRectangle(cornerRadius: size * 0.14))
            .overlay(
                RoundedRectangle(cornerRadius: size * 0.14)
                    .strokeBorder(Color.yamanote, lineWidth: size * 0.1)
            )
        }
        .padding(code == nil ? 0 : 2)
        .background(code == nil ? Color.clear : Color.black)
        .clipShape(RoundedRectangle(cornerRadius: size * 0.16))
    }
}

private extension Color {
    /// 山手線のラインカラー（ウグイス色）
    static let yamanote = Color(red: 0.50, green: 0.76, blue: 0.25)
}

#Preview {
    StationSignView()
        .padding(32)
}
