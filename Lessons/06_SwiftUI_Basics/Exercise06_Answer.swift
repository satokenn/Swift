// ============================================
// 📚 Lesson 06: SwiftUI基礎 - 解答
// ============================================
//
// ⚠️ 注意: 自力で解いてから見ることをお勧めします！
//
// ============================================

import SwiftUI

// ============================================
// MARK: - 問題1: 基本的なView構造
// ============================================

struct WelcomeView: View {
    var body: some View {
        Text("SwiftUIへようこそ！")
    }
}

// ============================================
// MARK: - 問題2: Textのモディファイア
// ============================================

struct StyledTextView: View {
    var body: some View {
        Text("スタイル付きテキスト")
            .font(.title)
            .foregroundColor(.blue)
    }
}

// ============================================
// MARK: - 問題3: VStackでレイアウト
// ============================================

struct VerticalLayoutView: View {
    var body: some View {
        VStack {
            Text("1番目")
            Text("2番目")
            Text("3番目")
        }
    }
}

// ============================================
// MARK: - 問題4: HStackでレイアウト
// ============================================

struct ToolRowView: View {
    var body: some View {
        HStack {
            Image(systemName: "pencil.tip")
            Text("ペン")
        }
    }
}

// ============================================
// MARK: - 問題5: Buttonの作成
// ============================================

struct ActionButtonView: View {
    var body: some View {
        Button("描画開始") {
            print("ボタンがタップされました")
        }
        .padding()
        .background(Color.blue)
        .foregroundColor(.white)
        .cornerRadius(8)
    }
}

// ============================================
// MARK: - 問題6: Spacerの使用
// ============================================

struct SpacedRowView: View {
    var body: some View {
        HStack {
            Text("ツール名")
            Spacer()
            Button("選択") { }
        }
        .padding()
    }
}

// ============================================
// MARK: - 問題7: レイアウトの組み合わせ
// ============================================

struct ToolCardView: View {
    var body: some View {
        VStack(spacing: 12) {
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
// MARK: - 問題8: ForEachでリスト表示
// ============================================

struct ToolListView: View {
    let tools = ["ペン", "マーカー", "消しゴム", "エアブラシ"]
    
    var body: some View {
        VStack(alignment: .leading) {
            ForEach(tools, id: \.self) { tool in
                Text(tool)
                    .padding(.vertical, 4)
            }
        }
    }
}

// ============================================
// MARK: - 問題9: ZStackで重ねる
// ============================================

struct OverlayView: View {
    var body: some View {
        ZStack {
            Color.blue
                .frame(width: 200, height: 100)
                .cornerRadius(12)
            
            Text("オーバーレイテキスト")
                .foregroundColor(.white)
                .fontWeight(.bold)
        }
    }
}
