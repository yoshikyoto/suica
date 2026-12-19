# suica

Suica をかざすと、改札でチャージ残高を使って通るときの「ピピッ」を鳴らす iOS アプリ。

## NFC の読み取りには有料の Apple Developer Program が必要

無料の Apple ID（Personal Team）は NFC Tag Reading に対応していないため、iPhone 向けのビルドが署名で失敗する。

```
Personal development teams, including "...", do not support the NFC Tag Reading capability.
```

[Apple Developer Program](https://developer.apple.com/programs/) に登録し、Xcode の Signing & Capabilities で Team を有料のチームに切り替えればビルドできる。

Personal Team で音を鳴らすボタンだけ試すなら、`suica.xcodeproj/project.xcproj` から `CODE_SIGN_ENTITLEMENTS[sdk=iphoneos*]` の行を一時的に消す。この状態では NFC を読み取れない。
