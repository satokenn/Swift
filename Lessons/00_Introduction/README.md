# Lesson 00: イントロダクション 🎉

このレッスンでは、Swiftの学習を始める前に知っておくべき基本事項を説明します。

## 📖 このレッスンで学ぶこと

- Swiftとは何か
- 開発環境のセットアップ
- SecHac4A-ArtProjectの概要

---

## Swift言語とは

**Swift**は、Appleが2014年に発表したプログラミング言語です。

### Swiftの特徴

| 特徴 | 説明 |
|------|------|
| **安全性** | オプショナル型などで実行時エラーを減らす設計 |
| **高速** | C言語に匹敵する実行速度 |
| **モダン** | クロージャ、ジェネリクスなど現代的な機能 |
| **読みやすい** | シンプルで直感的な構文 |

### Swiftで作れるもの

- iPhoneアプリ
- iPadアプリ
- macOSアプリ
- Apple Watchアプリ
- サーバーサイドアプリケーション

---

## 開発環境のセットアップ

### 必要なもの

1. **Mac** - macOS 13以降を推奨
2. **Xcode** - App Storeから無料でダウンロード

### Xcodeのインストール

1. App Storeを開く
2. 「Xcode」で検索
3. インストールボタンをクリック
4. インストール完了まで待つ（約10GB）

### Playgroundの作成方法

Playgroundは、コードをすぐに試せる環境です。

1. Xcodeを起動
2. メニュー > File > New > Playground
3. 「Blank」を選択
4. 保存場所を指定して「Create」

---

## SecHac4A-ArtProjectの紹介

### 何ができるアプリ？

「**人間が描いたという証明**」をするためのイラストアプリです。

- Apple Pencilで描画できる
- 描画の動きを詳細にログする
- オンライン/オフライン両方でログを保存

### なぜこのプロジェクトで学ぶの？

このプロジェクトには、Swiftの重要な概念がたくさん含まれています：

```
📁 プロジェクト構造

SecHac4A-ArtProject/
├── Models/               # データモデル
│   └── PencilLogEvent.swift
├── Logging/              # ロギング処理
│   ├── APIClient.swift
│   ├── OfflineLogStore.swift
│   └── PencilEventLogger.swift
└── Views/                # UI部分
    ├── ContentView.swift
    ├── CanvasContainerView.swift
    └── PencilCanvasView.swift
```

### 学べる技術

| レイヤー | 学べる技術 |
|---------|-----------|
| Models | 構造体、列挙型、Codable |
| Logging | クラス、非同期処理、ネットワーク |
| Views | SwiftUI、UIKit連携、PencilKit |

---

## 次のステップ

準備ができたら、[Lesson 01: Swift基礎](../01_Swift_Basics/)に進みましょう！

ここでは変数、定数、基本的なデータ型について学びます。

---

## 📚 参考リソース

- [Swift公式ドキュメント](https://docs.swift.org/swift-book/)
- [Apple Developer Documentation](https://developer.apple.com/documentation/)
- [Swift Playgrounds（iPad版）](https://www.apple.com/swift/playgrounds/)
