# Lesson 04: プロトコルと拡張 📋

このレッスンでは、Swiftのプロトコルと拡張（Extension）について学びます。

## 📖 このレッスンで学ぶこと

- プロトコルの定義と準拠
- プロトコルのメリット
- Extensionによる機能追加
- 標準プロトコルの活用

---

## プロトコル（Protocol）

プロトコルは、「型が持つべき機能」を定義する設計図です。

### 基本構文

```swift
protocol プロトコル名 {
    // 必要なプロパティ
    var プロパティ名: 型 { get }  // 読み取り専用
    var プロパティ名: 型 { get set }  // 読み書き可能
    
    // 必要なメソッド
    func メソッド名()
}
```

### 例：描画可能なものを表すプロトコル

```swift
protocol Drawable {
    var color: String { get }
    func draw()
}

// 構造体がプロトコルに準拠
struct Circle: Drawable {
    var color: String
    var radius: Double
    
    func draw() {
        print("\(color)色の円を描画します")
    }
}

struct Square: Drawable {
    var color: String
    var size: Double
    
    func draw() {
        print("\(color)色の四角を描画します")
    }
}
```

---

## プロトコルのメリット

異なる型を同じインターフェースで扱えます。

```swift
let shapes: [Drawable] = [
    Circle(color: "赤", radius: 10),
    Square(color: "青", size: 20)
]

for shape in shapes {
    shape.draw()  // 同じメソッドで呼び出せる
}
```

---

## Extension（拡張）

既存の型に新しい機能を追加できます。

### 基本構文

```swift
extension 型名 {
    // 新しいメソッドやプロパティ
}
```

### 例：Stringに機能を追加

```swift
extension String {
    // 文字列を逆順にして返すメソッド
    func reversed() -> String {
        return String(self.reversed())
    }
    
    // 文字数を返すコンピューテッドプロパティ
    var length: Int {
        return self.count
    }
}

let text = "Swift"
print(text.reversed())  // tfiwS
print(text.length)      // 5
```

---

## プロトコルへの準拠をExtensionで

```swift
protocol Describable {
    var description: String { get }
}

struct Point {
    var x: Double
    var y: Double
}

// Extensionでプロトコルに準拠
extension Point: Describable {
    var description: String {
        return "Point(\(x), \(y))"
    }
}
```

---

## 標準プロトコル

Swiftには便利な標準プロトコルがあります。

### Equatable

`==`で比較できるようにする

```swift
struct PencilPoint: Equatable {
    var x: Double
    var y: Double
}

let p1 = PencilPoint(x: 1, y: 2)
let p2 = PencilPoint(x: 1, y: 2)
print(p1 == p2)  // true
```

### Hashable

辞書のキーやSetの要素として使える

```swift
struct EventKey: Hashable {
    var id: String
    var type: String
}
```

### Codable

JSONなどにエンコード/デコードできる

```swift
struct LogEvent: Codable {
    var eventId: String
    var eventType: String
    var timestamp: Date
}

// JSONに変換
let event = LogEvent(eventId: "001", eventType: "draw", timestamp: Date())
let jsonData = try JSONEncoder().encode(event)
```

---

## コードリーディング 📖

以下は、SecHac4A-ArtProjectの`PencilLogEvent`モデルの**簡略版**です。
プロトコルへの準拠とその意味を読み取ってみましょう。

```swift
/// ペンシルログイベントの種類
enum EventType: String, Codable {
    case draw = "draw"
    case toolChange = "toolChange"
    case clear = "clear"
    case export = "export"
}

/// ペンシルログイベントを表す構造体
struct PencilLogEvent: Codable, Identifiable, Equatable {
    /// 一意のID
    let id: UUID
    
    /// イベントの種類
    let eventType: EventType
    
    /// イベントが発生した時刻
    let timestamp: Date
    
    /// 追加のメタデータ
    var metadata: [String: String]?
    
    /// イニシャライザ
    init(eventType: EventType, metadata: [String: String]? = nil) {
        self.id = UUID()
        self.eventType = eventType
        self.timestamp = Date()
        self.metadata = metadata
    }
}
```

### 🔍 リーディング課題

1. `PencilLogEvent`はいくつのプロトコルに準拠していますか？
2. `Codable`に準拠すると何ができるようになりますか？
3. `Identifiable`プロトコルには`id`プロパティが必要です。このコードではどのように満たしていますか？
4. `EventType`は`enum`（列挙型）ですが、`: String, Codable`は何を意味しますか？
5. `Equatable`に準拠すると何ができるようになりますか？

---

## 演習問題 💪

[Exercise04_Protocols.swift](./Exercise04_Protocols.swift)を開いて、穴埋め問題に挑戦してください！

---

## 次のステップ

このレッスンを終えたら、[Lesson 05: オプショナル](../05_Optionals/)に進みましょう！
