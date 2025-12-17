// ============================================
// 📚 Lesson 03: 構造体とクラス - 解答
// ============================================
//
// ⚠️ 注意: 自力で解いてから見ることをお勧めします！
//
// ============================================

import Foundation

// ============================================
// MARK: - 問題1: 構造体の定義
// ============================================

struct PencilPoint {
    var x: Double
    var y: Double
}

// ============================================
// MARK: - 問題2: プロパティの追加
// ============================================

struct StrokePoint {
    var x: Double
    var y: Double
    var pressure: Double
}

// ============================================
// MARK: - 問題3: メソッドの追加
// ============================================

struct Point2D {
    var x: Double
    var y: Double
    
    func distance(to other: Point2D) -> Double {
        let dx = other.x - self.x  // または単に x
        let dy = other.y - self.y  // または単に y
        return sqrt(dx * dx + dy * dy)
    }
}

// ============================================
// MARK: - 問題4: コンピューテッドプロパティ
// ============================================

struct Rectangle {
    var width: Double
    var height: Double
    
    var area: Double {
        return width * height
    }
}

// ============================================
// MARK: - 問題5: クラスの定義
// ============================================

class LogEvent {
    let eventId: String
    let eventType: String
    var timestamp: Date
    
    init(eventId: String, eventType: String) {
        self.eventId = eventId
        self.eventType = eventType
        self.timestamp = Date()
    }
}

// ============================================
// MARK: - 問題6: メソッドでプロパティを変更
// ============================================

struct Counter {
    var count: Int = 0
    
    mutating func increment() {
        count += 1
    }
}

// ============================================
// MARK: - 問題7: 静的プロパティ
// ============================================

struct ToolSettings {
    var brushSize: Double
    var opacity: Double
    
    static let defaultSettings = ToolSettings(brushSize: 5.0, opacity: 1.0)
}

// ============================================
// MARK: - 問題8: 値型と参照型の違い
// ============================================

// 構造体のテスト
// print(canvas1.name) の出力結果 → "Canvas A"
// （canvas2は完全なコピーなので、canvas2を変更してもcanvas1には影響しない）

// クラスのテスト
// print(refCanvas1.name) の出力結果 → "Canvas Y"
// （refCanvas2はrefCanvas1と同じオブジェクトを参照しているので、
//   refCanvas2を変更するとrefCanvas1も変わる）
