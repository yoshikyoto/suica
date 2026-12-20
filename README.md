# suica

Suica をかざすと、改札でチャージ残高を使って通るときの「ピピッ」を鳴らす iOS アプリ。

## NFC の読み取りには有料の Apple Developer Program が必要

無料の Apple ID（Personal Team）は NFC Tag Reading に対応していないため、iPhone 向けのビルドが署名で失敗する。

```
Personal development teams, including "...", do not support the NFC Tag Reading capability.
```

そのため、今は NFC の読み取りを無効にしている。有効にする手順は次のとおり。

- [Apple Developer Program](https://developer.apple.com/programs/) に登録し、Xcode の Signing & Capabilities で Team を有料のチームに切り替える
- `suica.xcodeproj/project.xcproj` の target の `build-settings` に次の行を足す
  - `"CODE_SIGN_ENTITLEMENTS[sdk=iphoneos*]": "suica.entitlements",`
- `suica/ContentView.swift` で、`CardReader` と「Suica を読み取る」ボタンのコメントアウトを外す
