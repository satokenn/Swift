# Lesson 01: Swift基礎 🔤

このレッスンでは、Swiftの最も基本的な要素について学びます。

## 📖 このレッスンで学ぶこと

- 変数（`var`）と定数（`let`）
- 基本的なデータ型
- 型推論と明示的な型指定
- 配列と辞書

---

## 変数と定数

Swiftでは、値を保存する方法が2種類あります。

### 変数 (`var`)

値を後から変更できます。

```swift
var greeting = "こんにちは"
greeting = "Hello"  // 変更OK
```

### 定数 (`let`)

一度設定したら変更できません。

```swift
let maximumScore = 100
// maximumScore = 200  // ❌ エラー！変更不可
```

> 💡 **ヒント**: 値を変更する必要がなければ、`let`を使うのがSwiftのベストプラクティスです。

---

## 基本的なデータ型

| 型 | 説明 | 例 |
|----|------|-----|
| `String` | 文字列 | `"Hello"` |
| `Int` | 整数 | `42` |
| `Double` | 小数 | `3.14` |
| `Bool` | 真偽値 | `true`, `false` |

### 型推論

Swiftは初期値から型を自動的に推測します。

```swift
let name = "Swift"      // String型と推論
let year = 2014         // Int型と推論
let pi = 3.14159        // Double型と推論
let isAwesome = true    // Bool型と推論
```

### 明示的な型指定

型を明示的に書くこともできます。

```swift
let name: String = "Swift"
let year: Int = 2014
```

---

## 配列と辞書

### 配列 (Array)

同じ型の値を順番に格納します。

```swift
var colors = ["赤", "青", "緑"]
colors.append("黄")  // 追加
let firstColor = colors[0]  // "赤"
```

### 辞書 (Dictionary)

キーと値のペアで格納します。

```swift
var scores = ["Alice": 85, "Bob": 92]
scores["Charlie"] = 78  // 追加
let aliceScore = scores["Alice"]  // Optional(85)
```

---

## コードリーディング 📖

以下のコードは、SecHac4A-ArtProjectの`PencilLogEvent`モデルの**簡略版**です。

どのような情報が保存されているか、読み取ってみましょう。

```swift
/// 描画イベントのログを表す構造体
struct PencilLogEvent {
    // イベントを識別するためのID
    let eventId: String
    
    // イベントの種類（"draw", "toolChange", "clear", "export"など）
    let eventType: String
    
    // イベントが発生した時刻
    let timestamp: Date
    
    // 追加情報（オプション）
    var metadata: [String: String]?
}
```

### 🔍 リーディング課題

上のコードを見て、以下の質問に答えてください：

1. この構造体には何個のプロパティがありますか？
2. `let`と`var`で定義されているプロパティの違いは何でしょう？
3. `eventType`にはどのような値が入りそうですか？
4. `metadata`の型に`?`がついていますが、これは何を意味しますか？（まだ分からなくてOK！Lesson 05で学びます）

---

## 演習問題 💪

[Exercise01_Variables.swift](./Exercise01_Variables.swift)を開いて、穴埋め問題に挑戦してください！

---

## 次のステップ

このレッスンを終えたら、[Lesson 02: 関数とクロージャ](../02_Functions_and_Closures/)に進みましょう！
