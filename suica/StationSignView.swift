import SwiftUI

/// JR 恵比寿駅の駅名標を模した看板
struct StationSignView: View {
    var body: some View {
        VStack(spacing: 0) {
            VStack(spacing: 0) {
                Text("えびす")
                    .font(.system(size: 15, weight: .bold))
                Text("恵比寿")
                    .font(.system(size: 46, weight: .heavy))
                Text("Ebisu")
                    .font(.system(size: 18, weight: .semibold))
            }
            .frame(maxWidth: .infinity)
            .overlay(alignment: .leading) {
                StationNumberBadge(code: "EBS", number: "21", size: 46)
            }
            .overlay(alignment: .bottomTrailing) {
                FareZoneMarks()
            }
            .padding(.horizontal, 14)
            .padding(.top, 10)
            .padding(.bottom, 8)

            ArrowBand()
                .fill(Color.yamanote)
                .frame(height: 16)

            HStack(alignment: .center) {
                neighbor("渋谷", roman: "Shibuya", number: "20", alignment: .leading)
                Spacer()
                neighbor("目黒", roman: "Meguro", number: "22", alignment: .trailing)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
        }
        .foregroundStyle(.black)
        .background(
            RoundedRectangle(cornerRadius: 6)
                .fill(.white)
                .stroke(Color(white: 0.75), lineWidth: 1)
                .shadow(color: .black.opacity(0.15), radius: 6, y: 3)
        )
        .lineLimit(1)
        .minimumScaleFactor(0.5)
    }

    /// 隣の駅。左右で番号と駅名の並びを入れ替える
    private func neighbor(
        _ name: String, roman: String, number: String, alignment: HorizontalAlignment
    ) -> some View {
        let label = VStack(alignment: alignment, spacing: 0) {
            Text(name)
                .font(.system(size: 17, weight: .bold))
            Text(roman)
                .font(.system(size: 11, weight: .semibold))
        }
        let badge = StationNumberBadge(code: nil, number: number, size: 26)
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

/// 「山」（山手線内）と「区」（東京都区内）の運賃の区域を示す印
private struct FareZoneMarks: View {
    var body: some View {
        HStack(spacing: 3) {
            ForEach(["山", "区"], id: \.self) { mark in
                Text(mark)
                    .font(.system(size: 11, weight: .bold))
                    .frame(width: 17, height: 17)
                    .overlay(Rectangle().stroke(.black, lineWidth: 1.2))
            }
        }
    }
}

/// 両端が矢印の形をした帯
private struct ArrowBand: Shape {
    func path(in rect: CGRect) -> Path {
        let tip = rect.height / 2
        var path = Path()
        path.move(to: CGPoint(x: rect.minX, y: rect.midY))
        path.addLine(to: CGPoint(x: rect.minX + tip, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX - tip, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.midY))
        path.addLine(to: CGPoint(x: rect.maxX - tip, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX + tip, y: rect.maxY))
        path.closeSubpath()
        return path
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
