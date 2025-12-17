// ============================================
// 📚 Lesson 02: 関数とクロージャ - 解答
// ============================================
//
// ⚠️ 注意: 自力で解いてから見ることをお勧めします！
//
// ============================================

import Foundation

// ============================================
// MARK: - 問題1: 基本的な関数
// ============================================

func addNumbers(a: Int, b: Int) -> Int {
    return a + b
}

// ============================================
// MARK: - 問題2: 戻り値がない関数
// ============================================

func logEvent(message: String) {
    print("[EVENT] \(message)")
}

// または明示的に:
// func logEvent(message: String) -> Void { ... }

// ============================================
// MARK: - 問題3: デフォルト引数
// ============================================

func createLogEvent(type: String, priority: Int = 1) -> String {
    return "Type: \(type), Priority: \(priority)"
}

// ============================================
// MARK: - 問題4: 外部引数名と内部引数名
// ============================================

func selectTool(with toolName: String) {
    print("選択されたツール: \(toolName)")
}

// ============================================
// MARK: - 問題5: 引数ラベルの省略
// ============================================

func clearCanvas(_ canvasId: String) {
    print("Canvas \(canvasId) をクリアしました")
}

// ============================================
// MARK: - 問題6: クロージャを変数に代入
// ============================================

let square: (Int) -> Int = { (number: Int) -> Int in
    return number * number
}

// または省略形:
// let square: (Int) -> Int = { $0 * $0 }

// ============================================
// MARK: - 問題7: クロージャを引数として渡す
// ============================================

let pressureValues = [0.5, 0.7, 0.9, 1.0]
let doubledPressures = pressureValues.map { $0 * 2 }

// または:
// let doubledPressures = pressureValues.map { value in value * 2 }

// ============================================
// MARK: - 問題8: 複数の処理を含むクロージャ
// ============================================

func processEvent(eventType: String, completion: (Bool, String) -> Void) {
    let success = eventType != "error"
    let message = success ? "処理成功" : "処理失敗"
    completion(success, message)
}

processEvent(eventType: "draw") { success, message in
    if success {
        print("✅ \(message)")
    } else {
        print("❌ \(message)")
    }
}
