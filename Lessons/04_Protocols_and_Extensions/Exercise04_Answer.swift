// ============================================
// 📚 Lesson 04: プロトコルと拡張 - 解答
// ============================================
//
// ⚠️ 注意: 自力で解いてから見ることをお勧めします！
//
// ============================================

import Foundation

// ============================================
// MARK: - 問題1: プロトコルの定義
// ============================================

protocol Loggable {
    var logMessage: String { get }
    func log()
}

// ============================================
// MARK: - 問題2: プロトコルへの準拠
// ============================================

struct DrawEvent: Loggable {
    let strokeCount: Int
    
    var logMessage: String {
        return "描画イベント: \(strokeCount)ストローク"
    }
    
    func log() {
        print(logMessage)
    }
}

// ============================================
// MARK: - 問題3: 複数のプロトコルへの準拠
// ============================================

struct ToolInfo: Equatable, CustomStringConvertible {
    var name: String
    var size: Double
    
    var description: String {
        return "\(name) (サイズ: \(size))"
    }
}

// ============================================
// MARK: - 問題4: Extensionの基本
// ============================================

extension Int {
    var squared: Int {
        return self * self
    }
}

// ============================================
// MARK: - 問題5: Extensionでメソッドを追加
// ============================================

extension String {
    func printAsLog() {
        print("[LOG] \(self)")
    }
}

// ============================================
// MARK: - 問題6: Extensionでプロトコルに準拠
// ============================================

struct ExportEvent {
    let fileName: String
    let fileSize: Int
}

extension ExportEvent: Loggable {
    var logMessage: String {
        return "エクスポート: \(fileName) (\(fileSize) bytes)"
    }
    
    func log() {
        print(logMessage)
    }
}

// ============================================
// MARK: - 問題7: Codableプロトコル
// ============================================

struct CanvasSetting: Codable {
    var width: Int
    var height: Int
    var backgroundColor: String
}

// ============================================
// MARK: - 問題8: プロトコルを型として使う
// ============================================

struct ClearEvent: Loggable {
    var logMessage: String { return "キャンバスをクリアしました" }
    func log() { print(logMessage) }
}

let events: [Loggable] = [
    DrawEvent(strokeCount: 3),
    ClearEvent(),
    ExportEvent(fileName: "test.png", fileSize: 512)
]

for event in events {
    event.log()
}
