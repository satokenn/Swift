// ============================================
// 📚 Lesson 06: SwiftUI基礎 - 演習問題
// ============================================
//
// このファイルには穴埋め形式の問題があります。
// 「/* ??? */」の部分を正しいコードに置き換えてください。
//
// 💡 ヒントはコメントに書いてあります
// 📖 答えは Exercise06_Answer.swift にあります
//
// ⚠️ 注意: このファイルはXcodeプロジェクト内で実行してください
//
// ============================================

import SwiftUI

// ============================================
// MARK: - 問題1: 基本的なView構造 (EASY)
// ============================================

/*
 🎯 課題:
 Viewプロトコルに準拠した構造体を完成させてください
 
 💡 ヒント:
 - struct 名前: View の形式で宣言します
 - body プロパティを実装します
*/

struct WelcomeView: /* ??? */ {
    var body: some View {
        Text("SwiftUIへようこそ！")
    }
}

// ============================================
// MARK: - 問題2: Textのモディファイア (EASY)
// ============================================

/*
 🎯 課題:
 Textにモディファイアを追加してスタイルを変更してください
 - フォントを .title に
 - 文字色を .blue に
 
 💡 ヒント:
 - .font(.title)
 - .foregroundColor(.blue)
*/

struct StyledTextView: View {
    var body: some View {
        Text("スタイル付きテキスト")
            /* ??? */
            /* ??? */
    }
}

// ============================================
// MARK: - 問題3: VStackでレイアウト (EASY)
// ============================================

/*
 🎯 課題:
 3つのテキストを縦に並べてください
 
 💡 ヒント:
 - VStack { } で囲みます
 - spacing: で間隔を指定できます
*/

struct VerticalLayoutView: View {
    var body: some View {
        /* ??? */ {
            Text("1番目")
            Text("2番目")
            Text("3番目")
        }
    }
}

// ============================================
// MARK: - 問題4: HStackでレイアウト (EASY)
// ============================================

/*
 🎯 課題:
 ツール名とアイコンを横に並べてください
 
 💡 ヒント:
 - HStack { } で囲みます
 - Image(systemName:)でSFシンボルを表示
*/

struct ToolRowView: View {
    var body: some View {
        /* ??? */ {
            Image(systemName: "pencil.tip")
            Text("ペン")
        }
    }
}

// ============================================
// MARK: - 問題5: Buttonの作成 (MEDIUM)
// ============================================

/*
 🎯 課題:
 タップするとメッセージを出力するボタンを作成してください
 
 💡 ヒント:
 - Button("ラベル") { アクション }
 - または Button(action:) { ラベルView }
*/

struct ActionButtonView: View {
    var body: some View {
        /* ??? */("描画開始") {
            print("ボタンがタップされました")
        }
        .padding()
        .background(Color.blue)
        .foregroundColor(.white)
        .cornerRadius(8)
    }
}

// ============================================
// MARK: - 問題6: Spacerの使用 (MEDIUM)
// ============================================

/*
 🎯 課題:
 左側にテキスト、右側にボタンを配置してください
 間は空白で埋めます
 
 💡 ヒント:
 - Spacer() で空白を作れます
 - HStack内で使うと横方向の空白になります
*/

struct SpacedRowView: View {
    var body: some View {
        HStack {
            Text("ツール名")
            /* ??? */
            Button("選択") { }
        }
        .padding()
    }
}

// ============================================
// MARK: - 問題7: レイアウトの組み合わせ (MEDIUM)
// ============================================

/*
 🎯 課題:
 カード風のレイアウトを作成してください
 - 上部にタイトル
 - 中央にアイコン
 - 下部に説明文
 
 💡 ヒント:
 - VStackで縦に並べます
 - 各要素に適切なモディファイアを追加
*/

struct ToolCardView: View {
    var body: some View {
        /* ??? */(spacing: 12) {
            Text("Apple Pencil")
                .font(.headline)
            
            Image(systemName: "pencil.tip")
                .font(.system(size: 50))
                .foregroundColor(.orange)
            
            Text("高精度な描画ツール")
                .font(.caption)
                .foregroundColor(.gray)
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

// ============================================
// MARK: - 問題8: ForEachでリスト表示 (CHALLENGE)
// ============================================

/*
 🎯 課題:
 配列のデータをForEachでリスト表示してください
 
 💡 ヒント:
 - ForEach(配列, id: \.self) { item in ... }
 - または ForEach(配列) { item in ... } (Identifiableの場合)
*/

struct ToolListView: View {
    let tools = ["ペン", "マーカー", "消しゴム", "エアブラシ"]
    
    var body: some View {
        VStack(alignment: .leading) {
            /* ??? */(tools, id: \.self) { tool in
                Text(tool)
                    .padding(.vertical, 4)
            }
        }
    }
}

// ============================================
// MARK: - 問題9: ZStackで重ねる (CHALLENGE)
// ============================================

/*
 🎯 課題:
 背景色の上にテキストを重ねてください
 
 💡 ヒント:
 - ZStack { } で要素を重ねられます
 - 先に書いた要素が後ろ、後に書いた要素が手前
*/

struct OverlayView: View {
    var body: some View {
        /* ??? */ {
            Color.blue
                .frame(width: 200, height: 100)
                .cornerRadius(12)
            
            Text("オーバーレイテキスト")
                .foregroundColor(.white)
                .fontWeight(.bold)
        }
    }
}

// ============================================
// MARK: - プレビュー
// ============================================

#Preview("Welcome") {
    WelcomeView()
}

#Preview("Styled Text") {
    StyledTextView()
}

#Preview("Vertical Layout") {
    VerticalLayoutView()
}

#Preview("Tool Row") {
    ToolRowView()
}

#Preview("Action Button") {
    ActionButtonView()
}

#Preview("Spaced Row") {
    SpacedRowView()
}

#Preview("Tool Card") {
    ToolCardView()
}

#Preview("Tool List") {
    ToolListView()
}

#Preview("Overlay") {
    OverlayView()
}

// ============================================
// 🎉 お疲れ様でした！
// ============================================
//
// 全ての問題が解けたら、Exercise06_Answer.swift で
// 答え合わせをしてください。
//
// 次は Lesson 07: 状態管理 に進みましょう！
// ============================================
