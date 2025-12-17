// ============================================
// 📚 Lesson 05: オプショナル - 解答
// ============================================
//
// ⚠️ 注意: 自力で解いてから見ることをお勧めします！
//
// ============================================

import Foundation

// ============================================
// MARK: - 問題1: オプショナルの宣言
// ============================================

var selectedToolName: String?
selectedToolName = nil
selectedToolName = "Apple Pencil"

// ============================================
// MARK: - 問題2: if let でアンラップ
// ============================================

let canvasSize: Int? = 1024

if let size = canvasSize {
    print("キャンバスサイズ: \(size)")
} else {
    print("サイズが設定されていません")
}

// ============================================
// MARK: - 問題3: guard let でアンラップ
// ============================================

func processEvent(eventId: String?) {
    guard let id = eventId else {
        print("イベントIDがありません")
        return
    }
    
    print("イベントを処理: \(id)")
}

// ============================================
// MARK: - 問題4: nil合体演算子
// ============================================

let brushSize: Double? = nil
let actualSize = brushSize ?? 5.0

// ============================================
// MARK: - 問題5: オプショナルチェイニング
// ============================================

struct Artist {
    var name: String
    var portfolioURL: String?
}

let artist: Artist? = Artist(name: "田中", portfolioURL: "https://example.com")
let artistName = artist?.name

// ============================================
// MARK: - 問題6: 複数のオプショナルを連鎖
// ============================================

struct Settings {
    var theme: Theme?
}

struct Theme {
    var primaryColor: String?
}

let settings: Settings? = Settings(theme: Theme(primaryColor: "blue"))
let color = settings?.theme?.primaryColor ?? "デフォルト"

// ============================================
// MARK: - 問題7: 辞書からの値の取得
// ============================================

let eventMetadata: [String: String] = [
    "type": "draw",
    "tool": "pencil"
]

let priority = eventMetadata["priority"] ?? "normal"

// ============================================
// MARK: - 問題8: 複数のオプショナルを同時にアンラップ
// ============================================

let width: Int? = 1920
let height: Int? = 1080

if let w = width, let h = height {
    print("解像度: \(w) x \(h)")
} else {
    print("解像度が不明です")
}

// ============================================
// MARK: - 問題9: オプショナルマップ
// ============================================

let inputString: String? = "42"
let number = inputString.map { Int($0) ?? 0 } ?? 0

// 別解:
// let number = inputString.flatMap { Int($0) } ?? 0
