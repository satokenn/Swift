# Swift学習コンテンツ 📚

このリポジトリは、**SecHac4A-ArtProject**（Apple Pencilの描画をロギングするiPadアプリ）をベースにしたSwift学習コンテンツです。

## 🎯 学習目標

- Swiftのコードを**読める**ようになる
- 穴埋め形式で**実際にコードを書く**体験をする
- 段階的にSwiftの概念を理解する

## 📖 レッスン一覧

| レッスン | 内容 | 難易度 |
|---------|------|--------|
| [00_Introduction](./Lessons/00_Introduction/) | イントロダクション | ⭐ |
| [01_Swift_Basics](./Lessons/01_Swift_Basics/) | 変数・定数・基本型 | ⭐ |
| [02_Functions_and_Closures](./Lessons/02_Functions_and_Closures/) | 関数とクロージャ | ⭐⭐ |
| [03_Structs_and_Classes](./Lessons/03_Structs_and_Classes/) | 構造体とクラス | ⭐⭐ |
| [04_Protocols_and_Extensions](./Lessons/04_Protocols_and_Extensions/) | プロトコルと拡張 | ⭐⭐⭐ |
| [05_Optionals](./Lessons/05_Optionals/) | オプショナル型 | ⭐⭐ |
| [06_SwiftUI_Basics](./Lessons/06_SwiftUI_Basics/) | SwiftUI基礎 | ⭐⭐ |
| [07_State_Management](./Lessons/07_State_Management/) | 状態管理 | ⭐⭐⭐ |
| [08_UIKit_Integration](./Lessons/08_UIKit_Integration/) | UIKit連携 | ⭐⭐⭐ |

## 🚀 はじめ方

### 必要な環境
- macOS
- Xcode 15以降

### 学習の進め方

1. 各レッスンの`README.md`を読んで概要を理解
2. `Exercise_*.swift`の穴埋め問題に挑戦
3. `Reading_Challenge.md`でコードリーディング課題に取り組む
4. 分からない場合はヒントを参考に

### Playgroundでの実行

`Playground/`フォルダにあるPlaygroundファイルをXcodeで開くと、コードをインタラクティブに実行できます。

## 📁 ディレクトリ構成

```
Swift/
├── README.md                 # このファイル
├── Lessons/                  # レッスン本体
│   ├── 00_Introduction/      # イントロダクション
│   ├── 01_Swift_Basics/      # Swift基礎
│   ├── 02_Functions_and_Closures/
│   ├── 03_Structs_and_Classes/
│   ├── 04_Protocols_and_Extensions/
│   ├── 05_Optionals/
│   ├── 06_SwiftUI_Basics/
│   ├── 07_State_Management/
│   └── 08_UIKit_Integration/
└── Playground/               # 実行可能なPlayground
```

## 🎨 SecHac4A-ArtProjectについて

このプロジェクトは「人間が描いたという証明」をするためのイラストアプリです。Apple Pencilの動きを詳細にログする仕組みを持ち、以下の3層構造で設計されています：

- **Models**: データモデル（`PencilLogEvent`など）
- **Logging**: ロギング処理（`APIClient`, `OfflineLogStore`, `PencilEventLogger`）
- **Views**: UI層（`PencilCanvasView`, `CanvasContainerView`, `ContentView`）

このアーキテクチャを理解することで、実践的なiOSアプリ開発のスキルが身につきます。

## ⚠️ 注意事項

- 各演習の答えは`*_Answer.swift`ファイルにあります
- 自力で解いてから答えを確認することをお勧めします
- 分からない場合は、まずヒントとコードコメントを読んでみてください
