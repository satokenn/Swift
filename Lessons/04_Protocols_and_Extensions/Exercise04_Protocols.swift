// ============================================
// 📚 Lesson 04: プロトコルと拡張 - 演習問題
// ============================================
//
// このファイルには穴埋め形式の問題があります。
// 「/* ??? */」の部分を正しいコードに置き換えてください。
//
// 💡 ヒントはコメントに書いてあります
// 📖 答えは Exercise04_Answer.swift にあります
//
// ============================================

import Foundation

// ============================================
// MARK: - 問題1: プロトコルの定義 (EASY)
// ============================================

/*
 🎯 課題:
 「ログに記録できるもの」を表すプロトコルを完成させてください
 
 💡 ヒント:
 - プロトコルは protocol キーワードで定義します
 - プロパティには { get } または { get set } をつけます
*/

/* ??? */ Loggable {
    var logMessage: String { get }
    func log()
}

// ============================================
// MARK: - 問題2: プロトコルへの準拠 (EASY)
// ============================================

/*
 🎯 課題:
 構造体をLoggableプロトコルに準拠させてください
 
 💡 ヒント:
 - 準拠は struct 名前: プロトコル名 の形式で宣言します
 - プロトコルで要求されているプロパティとメソッドを実装します
*/

struct DrawEvent: /* ??? */ {
    let strokeCount: Int
    
    var logMessage: String {
        return "描画イベント: \(strokeCount)ストローク"
    }
    
    func log() {
        print(logMessage)
    }
}

// 確認用
let drawEvent = DrawEvent(strokeCount: 5)
drawEvent.log()

// ============================================
// MARK: - 問題3: 複数のプロトコルへの準拠 (MEDIUM)
// ============================================

/*
 🎯 課題:
 構造体を複数のプロトコルに準拠させてください
 - Equatable: == で比較可能にする
 - CustomStringConvertible: description プロパティを持つ
 
 💡 ヒント:
 - 複数のプロトコルはカンマで区切ります
 - 例: struct MyStruct: Protocol1, Protocol2
*/

struct ToolInfo: /* ??? */ {
    var name: String
    var size: Double
    
    var description: String {
        return "\(name) (サイズ: \(size))"
    }
}

// 確認用
let tool1 = ToolInfo(name: "ペン", size: 5.0)
let tool2 = ToolInfo(name: "ペン", size: 5.0)
print(tool1 == tool2)  // true と表示されるはず
print(tool1.description)

// ============================================
// MARK: - 問題4: Extensionの基本 (MEDIUM)
// ============================================

/*
 🎯 課題:
 Int型に「2乗した値を返す」プロパティを追加してください
 
 💡 ヒント:
 - extension 型名 { } で拡張します
 - コンピューテッドプロパティを追加できます
*/

/* ??? */ Int {
    var squared: Int {
        return self * self
    }
}

// 確認用
let number = 5
print("\(number)の2乗: \(number.squared)")  // 25と表示されるはず

// ============================================
// MARK: - 問題5: Extensionでメソッドを追加 (MEDIUM)
// ============================================

/*
 🎯 課題:
 String型に「ログ形式で出力する」メソッドを追加してください
 
 💡 ヒント:
 - funcでメソッドを追加できます
 - selfで自分自身（文字列の値）にアクセスできます
*/

extension String {
    func printAsLog() {
        print("[LOG] /* ??? */")
    }
}

// 確認用
"アプリが起動しました".printAsLog()  // [LOG] アプリが起動しました

// ============================================
// MARK: - 問題6: ExtensionでプロトコルRに準拠 (MEDIUM)
// ============================================

/*
 🎯 課題:
 既存の構造体をExtensionでLoggableプロトコルに準拠させてください
 
 💡 ヒント:
 - extension 型名: プロトコル名 の形式で書きます
 - プロトコルで要求されているものを実装します
*/

struct ExportEvent {
    let fileName: String
    let fileSize: Int
}

extension ExportEvent: /* ??? */ {
    var logMessage: String {
        return "エクスポート: \(fileName) (\(fileSize) bytes)"
    }
    
    func log() {
        print(logMessage)
    }
}

// 確認用
let exportEvent = ExportEvent(fileName: "artwork.png", fileSize: 1024)
exportEvent.log()

// ============================================
// MARK: - 問題7: Codableプロトコル (CHALLENGE)
// ============================================

/*
 🎯 課題:
 JSONにエンコード可能な構造体を作成してください
 
 💡 ヒント:
 - Codable プロトコルに準拠させます
 - プロパティがすべてCodable対応型なら自動で実装されます
*/

struct CanvasSetting: /* ??? */ {
    var width: Int
    var height: Int
    var backgroundColor: String
}

// 確認用（変更しないでください）
let settings = CanvasSetting(width: 1024, height: 768, backgroundColor: "white")
if let jsonData = try? JSONEncoder().encode(settings),
   let jsonString = String(data: jsonData, encoding: .utf8) {
    print("JSON: \(jsonString)")
}

// ============================================
// MARK: - 問題8: プロトコルを型として使う (CHALLENGE)
// ============================================

/*
 🎯 課題:
 異なる型をプロトコル型の配列に格納し、ループで処理してください
 
 💡 ヒント:
 - プロトコル型を配列の要素型として使えます
 - 例: [Loggable]
*/

struct ClearEvent: Loggable {
    var logMessage: String { return "キャンバスをクリアしました" }
    func log() { print(logMessage) }
}

// 異なる型を1つの配列に格納
let events: [/* ??? */] = [
    DrawEvent(strokeCount: 3),
    ClearEvent(),
    ExportEvent(fileName: "test.png", fileSize: 512)
]

// 全てのイベントをログ出力
for event in events {
    event.log()
}

// ============================================
// 🎉 お疲れ様でした！
// ============================================
//
// 全ての問題が解けたら、Exercise04_Answer.swift で
// 答え合わせをしてください。
//
// 次は Lesson 05: オプショナル に進みましょう！
// ============================================
