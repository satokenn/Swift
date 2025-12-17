// ============================================
// 📚 Lesson 03: 構造体とクラス - 演習問題
// ============================================
//
// このファイルには穴埋め形式の問題があります。
// 「/* ??? */」の部分を正しいコードに置き換えてください。
//
// 💡 ヒントはコメントに書いてあります
// 📖 答えは Exercise03_Answer.swift にあります
//
// ============================================

import Foundation

// ============================================
// MARK: - 問題1: 構造体の定義 (EASY)
// ============================================

/*
 🎯 課題:
 Apple Pencilの座標を表す構造体を完成させてください
 
 💡 ヒント:
 - 構造体は struct キーワードで定義します
 - プロパティは var または let で宣言します
*/

/* ??? */ PencilPoint {
    var x: Double
    var y: Double
}

// 確認用
let point = PencilPoint(x: 100.0, y: 200.0)
print("座標: (\(point.x), \(point.y))")

// ============================================
// MARK: - 問題2: プロパティの追加 (EASY)
// ============================================

/*
 🎯 課題:
 以下の構造体に「pressure」（筆圧）プロパティを追加してください
 型は Double です
 
 💡 ヒント:
 - プロパティは他のプロパティと同じ形式で追加します
*/

struct StrokePoint {
    var x: Double
    var y: Double
    /* ??? */  // pressure プロパティを追加
}

// 確認用
let strokePoint = StrokePoint(x: 50.0, y: 75.0, pressure: 0.8)
print("筆圧: \(strokePoint.pressure)")

// ============================================
// MARK: - 問題3: メソッドの追加 (MEDIUM)
// ============================================

/*
 🎯 課題:
 構造体にメソッドを追加してください
 2点間の距離を計算するメソッドです
 
 💡 ヒント:
 - メソッドは func キーワードで定義します
 - 距離の公式: sqrt((x2-x1)² + (y2-y1)²)
 - sqrt() は平方根を計算する関数です
*/

struct Point2D {
    var x: Double
    var y: Double
    
    // 別の点との距離を計算するメソッドを追加してください
    func distance(to other: Point2D) -> Double {
        let dx = other.x - /* ??? */
        let dy = other.y - /* ??? */
        return sqrt(dx * dx + dy * dy)
    }
}

// 確認用
let p1 = Point2D(x: 0, y: 0)
let p2 = Point2D(x: 3, y: 4)
print("距離: \(p1.distance(to: p2))")  // 5.0と表示されるはず

// ============================================
// MARK: - 問題4: コンピューテッドプロパティ (MEDIUM)
// ============================================

/*
 🎯 課題:
 面積を計算するコンピューテッドプロパティを追加してください
 
 💡 ヒント:
 - コンピューテッドプロパティは { } の中に処理を書きます
 - 長方形の面積 = 幅 × 高さ
*/

struct Rectangle {
    var width: Double
    var height: Double
    
    // 面積を返すコンピューテッドプロパティ
    var area: Double {
        /* ??? */
    }
}

// 確認用
let rect = Rectangle(width: 10, height: 5)
print("面積: \(rect.area)")  // 50.0と表示されるはず

// ============================================
// MARK: - 問題5: クラスの定義 (MEDIUM)
// ============================================

/*
 🎯 課題:
 イベントを記録するクラスを完成させてください
 イニシャライザを追加する必要があります
 
 💡 ヒント:
 - クラスのイニシャライザは init(...) で定義します
 - self.プロパティ = 引数 の形式で初期化します
*/

class LogEvent {
    let eventId: String
    let eventType: String
    var timestamp: Date
    
    // イニシャライザを完成させてください
    init(eventId: String, eventType: String) {
        self.eventId = /* ??? */
        self.eventType = /* ??? */
        self.timestamp = Date()  // 現在時刻
    }
}

// 確認用
let event = LogEvent(eventId: "001", eventType: "draw")
print("イベント: \(event.eventId) - \(event.eventType)")

// ============================================
// MARK: - 問題6: メソッドでプロパティを変更 (MEDIUM)
// ============================================

/*
 🎯 課題:
 カウンターを増やすメソッドを追加してください
 
 💡 ヒント:
 - 構造体のメソッドでプロパティを変更する場合は
   func の前に mutating キーワードが必要です
*/

struct Counter {
    var count: Int = 0
    
    // カウントを1増やすメソッド
    /* ??? */ func increment() {
        count += 1
    }
}

// 確認用
var counter = Counter()
counter.increment()
counter.increment()
print("カウント: \(counter.count)")  // 2と表示されるはず

// ============================================
// MARK: - 問題7: 静的プロパティ (CHALLENGE)
// ============================================

/*
 🎯 課題:
 デフォルト設定を表す静的プロパティを追加してください
 
 💡 ヒント:
 - 静的プロパティは static キーワードを使います
 - インスタンスを作らずに型名から直接アクセスできます
*/

struct ToolSettings {
    var brushSize: Double
    var opacity: Double
    
    // デフォルト設定（brushSize: 5.0, opacity: 1.0）
    /* ??? */ let defaultSettings = ToolSettings(brushSize: 5.0, opacity: 1.0)
}

// 確認用（インスタンスではなく型からアクセス）
print("デフォルトブラシサイズ: \(ToolSettings.defaultSettings.brushSize)")

// ============================================
// MARK: - 問題8: 値型と参照型の違い (CHALLENGE)
// ============================================

/*
 🎯 課題:
 以下のコードの出力結果を予想してください
 「???」の部分に予想される値をコメントで書いてください
 
 💡 ヒント:
 - 構造体は値型（コピーされる）
 - クラスは参照型（参照がコピーされる）
*/

struct ValueCanvas {
    var name: String
}

class ReferenceCanvas {
    var name: String
    init(name: String) { self.name = name }
}

// 構造体のテスト
var canvas1 = ValueCanvas(name: "Canvas A")
var canvas2 = canvas1
canvas2.name = "Canvas B"
// print(canvas1.name) の出力結果は？ → ???

// クラスのテスト
var refCanvas1 = ReferenceCanvas(name: "Canvas X")
var refCanvas2 = refCanvas1
refCanvas2.name = "Canvas Y"
// print(refCanvas1.name) の出力結果は？ → ???

// ============================================
// 🎉 お疲れ様でした！
// ============================================
//
// 全ての問題が解けたら、Exercise03_Answer.swift で
// 答え合わせをしてください。
//
// 次は Lesson 04: プロトコルと拡張 に進みましょう！
// ============================================
