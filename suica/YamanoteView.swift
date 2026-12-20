import SwiftUI

/// 山手線の画面
struct YamanoteView: View {
    var body: some View {
        ContentUnavailableView("山手線", systemImage: "tram.fill", description: Text("準備中"))
    }
}

#Preview {
    YamanoteView()
}
