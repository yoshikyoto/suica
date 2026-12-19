#if os(iOS)
import CoreNFC

/// Suica などの FeliCa カードがかざされたことを検出する
final class CardReader: NSObject, NFCTagReaderSessionDelegate {
    private var session: NFCTagReaderSession?
    private var onDetect: (() -> Void)?

    /// この端末で NFC を読み取れるか
    static var isAvailable: Bool {
        NFCTagReaderSession.readingAvailable
    }

    /// 読み取り画面を出し、カードがかざされたら `onDetect` を呼ぶ
    func begin(onDetect: @escaping () -> Void) {
        self.onDetect = onDetect
        // queue に .main を渡しているので、デリゲートはメインスレッドで呼ばれる
        session = NFCTagReaderSession(pollingOption: .iso18092, delegate: self, queue: .main)
        session?.alertMessage = "Suica をかざしてください"
        session?.begin()
    }

    nonisolated func tagReaderSessionDidBecomeActive(_ session: NFCTagReaderSession) {}

    nonisolated func tagReaderSession(_ session: NFCTagReaderSession, didInvalidateWithError error: Error) {
        MainActor.assumeIsolated {
            self.session = nil
        }
    }

    nonisolated func tagReaderSession(_ session: NFCTagReaderSession, didDetect tags: [NFCTag]) {
        MainActor.assumeIsolated {
            onDetect?()
        }
        session.alertMessage = "ピピッ"
        session.invalidate()
    }
}
#endif
