# Lesson 03: 構造体とクラス 🏗️

このレッスンでは、Swiftのカスタムデータ型である構造体とクラスについて学びます。

## 📖 このレッスンで学ぶこと

- 構造体（struct）の定義
- クラス（class）の定義
- プロパティとメソッド
- イニシャライザ
- 構造体とクラスの違い

---

## 構造体（Struct）

構造体は、関連するデータをまとめて1つの型として定義できます。

### 基本構文

```swift
struct 構造体名 {
    // プロパティ（データ）
    var プロパティ名: 型
    
    // メソッド（機能）
    func メソッド名() {
        // 処理
    }
}
```

### 例：座標を表す構造体

```swift
struct Point {
    var x: Double
    var y: Double
    
    func description() -> String {
        return "(\(x), \(y))"
    }
}

// インスタンスの作成
var point = Point(x: 100.0, y: 200.0)
print(point.description())  // (100.0, 200.0)
```

---

## クラス（Class）

クラスも構造体と似ていますが、いくつかの違いがあります。

### 基本構文

```swift
class クラス名 {
    var プロパティ名: 型
    
    // イニシャライザ（初期化処理）
    init(引数: 型) {
        self.プロパティ名 = 引数
    }
    
    func メソッド名() {
        // 処理
    }
}
```

### 例：ログイベントのクラス

```swift
class EventLogger {
    var eventCount: Int = 0
    
    func log(message: String) {
        eventCount += 1
        print("[\(eventCount)] \(message)")
    }
}

let logger = EventLogger()
logger.log(message: "描画開始")  // [1] 描画開始
logger.log(message: "描画終了")  // [2] 描画終了
```

---

## 構造体 vs クラス

| 特徴 | 構造体（Struct） | クラス（Class） |
|------|-----------------|----------------|
| 型の種類 | 値型 | 参照型 |
| コピー | 値がコピーされる | 参照がコピーされる |
| 継承 | できない | できる |
| イニシャライザ | 自動生成される | 明示的に書く必要がある |

### 値型 vs 参照型

```swift
// 構造体（値型）
struct ValuePoint {
    var x: Int
}

var point1 = ValuePoint(x: 10)
var point2 = point1  // コピーされる
point2.x = 20
print(point1.x)  // 10 のまま！

// クラス（参照型）
class ReferencePoint {
    var x: Int
    init(x: Int) { self.x = x }
}

var refPoint1 = ReferencePoint(x: 10)
var refPoint2 = refPoint1  // 参照がコピーされる
refPoint2.x = 20
print(refPoint1.x)  // 20 に変わる！
```

> 💡 **ヒント**: Swiftでは、特別な理由がなければ**構造体**を使うことが推奨されています。

---

## プロパティの種類

### ストアドプロパティ

値を保存するプロパティです。

```swift
struct Circle {
    var radius: Double  // ストアドプロパティ
}
```

### コンピューテッドプロパティ

計算によって値を返すプロパティです。

```swift
struct Circle {
    var radius: Double
    
    // 計算して返す（保存しない）
    var area: Double {
        return Double.pi * radius * radius
    }
}

let circle = Circle(radius: 5)
print(circle.area)  // 78.5398...
```

---

## コードリーディング 📖

以下は、SecHac4A-ArtProjectの`CanvasSettings`モデルの**簡略版**です。
構造体の定義を読み取ってみましょう。

```swift
/// キャンバスの設定を表す構造体
struct CanvasSettings {
    /// キャンバスの幅（ピクセル）
    var width: CGFloat
    
    /// キャンバスの高さ（ピクセル）
    var height: CGFloat
    
    /// 背景色
    var backgroundColor: UIColor
    
    /// アスペクト比を計算するコンピューテッドプロパティ
    var aspectRatio: CGFloat {
        return width / height
    }
    
    /// 正方形かどうかを判定
    var isSquare: Bool {
        return width == height
    }
    
    /// デフォルト設定
    static let defaultSettings = CanvasSettings(
        width: 1024,
        height: 768,
        backgroundColor: .white
    )
}
```

### 🔍 リーディング課題

1. この構造体にはいくつのストアドプロパティがありますか？
2. コンピューテッドプロパティはいくつありますか？それぞれ何を計算していますか？
3. `static let defaultSettings`の`static`は何を意味しますか？（調べてみましょう）
4. なぜ`aspectRatio`と`isSquare`はストアドプロパティではなくコンピューテッドプロパティとして定義されているのでしょうか？

---

## 演習問題 💪

[Exercise03_Models.swift](./Exercise03_Models.swift)を開いて、穴埋め問題に挑戦してください！

---

## 次のステップ

このレッスンを終えたら、[Lesson 04: プロトコルと拡張](../04_Protocols_and_Extensions/)に進みましょう！
