// ============================================
// 📚 Swift Learning Playground
// ============================================
//
// このPlaygroundでは、各レッスンで学んだ内容を
// 実際に実行して確認できます。
//
// 各セクションのコメントを外して実行してみましょう！
//
// ============================================

import Foundation

// ============================================
// MARK: - Lesson 01: Swift基礎
// ============================================

print("=== Lesson 01: Swift基礎 ===\n")

// 変数と定数
var message = "Hello, Swift!"
let pi = 3.14159

print("変数: \(message)")
print("定数: \(pi)")

// 型推論
let inferredString = "型が推論される"  // String
let inferredNumber = 42                 // Int
let inferredDecimal = 3.14              // Double

// 配列
var tools = ["ペン", "マーカー", "消しゴム"]
tools.append("エアブラシ")
print("ツール: \(tools)")

// 辞書
var eventTypes = [
    "draw": "描画イベント",
    "clear": "クリアイベント"
]
eventTypes["export"] = "エクスポートイベント"
print("イベント: \(eventTypes)")

print("")

// ============================================
// MARK: - Lesson 02: 関数とクロージャ
// ============================================

print("=== Lesson 02: 関数とクロージャ ===\n")

// 基本的な関数
func greet(name: String) -> String {
    return "こんにちは、\(name)さん！"
}

print(greet(name: "Swift"))

// デフォルト引数
func createEvent(type: String, priority: Int = 1) -> String {
    return "イベント: \(type), 優先度: \(priority)"
}

print(createEvent(type: "draw"))
print(createEvent(type: "export", priority: 5))

// クロージャ
let square = { (n: Int) -> Int in
    return n * n
}
print("5の2乗: \(square(5))")

// 配列とクロージャ
let numbers = [1, 2, 3, 4, 5]
let doubled = numbers.map { $0 * 2 }
print("2倍: \(doubled)")

print("")

// ============================================
// MARK: - Lesson 03: 構造体とクラス
// ============================================

print("=== Lesson 03: 構造体とクラス ===\n")

// 構造体
struct Point {
    var x: Double
    var y: Double
    
    var description: String {
        return "(\(x), \(y))"
    }
    
    func distance(to other: Point) -> Double {
        let dx = other.x - x
        let dy = other.y - y
        return sqrt(dx * dx + dy * dy)
    }
}

let p1 = Point(x: 0, y: 0)
let p2 = Point(x: 3, y: 4)
print("点1: \(p1.description)")
print("点2: \(p2.description)")
print("距離: \(p1.distance(to: p2))")

// クラス
class Counter {
    var count = 0
    
    func increment() {
        count += 1
    }
}

let counter = Counter()
counter.increment()
counter.increment()
print("カウント: \(counter.count)")

print("")

// ============================================
// MARK: - Lesson 04: プロトコルと拡張
// ============================================

print("=== Lesson 04: プロトコルと拡張 ===\n")

// プロトコル
protocol Drawable {
    func draw()
}

struct Circle: Drawable {
    var radius: Double
    
    func draw() {
        print("半径\(radius)の円を描画")
    }
}

struct Square: Drawable {
    var size: Double
    
    func draw() {
        print("サイズ\(size)の四角を描画")
    }
}

let shapes: [Drawable] = [Circle(radius: 5), Square(size: 10)]
for shape in shapes {
    shape.draw()
}

// Extension
extension Int {
    var squared: Int {
        return self * self
    }
}

print("7の2乗: \(7.squared)")

print("")

// ============================================
// MARK: - Lesson 05: オプショナル
// ============================================

print("=== Lesson 05: オプショナル ===\n")

// オプショナルの宣言
var optionalName: String? = "Swift"

// if let
if let name = optionalName {
    print("名前: \(name)")
}

// nil合体演算子
let displayName = optionalName ?? "デフォルト"
print("表示名: \(displayName)")

// guard let
func processValue(_ value: Int?) {
    guard let v = value else {
        print("値がありません")
        return
    }
    print("値: \(v)")
}

processValue(42)
processValue(nil)

// オプショナルチェイニング
struct User {
    var name: String
    var email: String?
}

let user: User? = User(name: "太郎", email: nil)
let emailLength = user?.email?.count
print("メールの長さ: \(emailLength ?? 0)")

print("")

// ============================================
// MARK: - 実行確認
// ============================================

print("===================")
print("Playground実行完了！")
print("===================")

// ============================================
// 💡 ヒント
// ============================================
//
// - Lesson 06〜08はSwiftUIを使用するため、
//   Xcodeプロジェクトで実行してください。
//
// - 各Lessonフォルダの演習問題（Exercise_*.swift）に
//   挑戦してみましょう！
//
// ============================================
