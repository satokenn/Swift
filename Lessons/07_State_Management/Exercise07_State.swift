// ============================================
// 📚 Lesson 07: 状態管理 - 演習問題
// ============================================
//
// このファイルには穴埋め形式の問題があります。
// 「/* ??? */」の部分を正しいコードに置き換えてください。
//
// 💡 ヒントはコメントに書いてあります
// 📖 答えは Exercise07_Answer.swift にあります
//
// ⚠️ 注意: このファイルはXcodeプロジェクト内で実行してください
//
// ============================================

import SwiftUI

// ============================================
// MARK: - 問題1: @Stateの基本 (EASY)
// ============================================

/*
 🎯 課題:
 ボタンを押すとカウントが増えるViewを作成してください
 
 💡 ヒント:
 - @State private var でローカル状態を宣言
 - 値を変更するとUIが自動更新される
*/

struct CounterView: View {
    /* ??? */ private var count = 0
    
    var body: some View {
        VStack(spacing: 20) {
            Text("カウント: \(count)")
                .font(.largeTitle)
            
            Button("カウントアップ") {
                count += 1
            }
            .buttonStyle(.borderedProminent)
        }
    }
}

// ============================================
// MARK: - 問題2: @Stateでトグル (EASY)
// ============================================

/*
 🎯 課題:
 オン/オフを切り替えるトグルを作成してください
 
 💡 ヒント:
 - Bool型の@Stateを使用
 - Toggle("ラベル", isOn: $変数)
*/

struct ToggleView: View {
    @State private var isEnabled = false
    
    var body: some View {
        VStack {
            Toggle("機能を有効にする", isOn: /* ??? */)
                .padding()
            
            Text(isEnabled ? "有効" : "無効")
                .foregroundColor(isEnabled ? .green : .red)
        }
    }
}

// ============================================
// MARK: - 問題3: @Bindingを受け取る (MEDIUM)
// ============================================

/*
 🎯 課題:
 親Viewから渡された値を表示・変更するViewを完成させてください
 
 💡 ヒント:
 - @Binding var で親からの参照を受け取る
 - 子Viewで変更すると親の値も変わる
*/

struct ToolSelectorView: View {
    /* ??? */ var selectedTool: String
    let tools = ["pencil", "marker", "eraser"]
    
    var body: some View {
        HStack {
            ForEach(tools, id: \.self) { tool in
                Button(tool) {
                    selectedTool = tool
                }
                .padding(8)
                .background(selectedTool == tool ? Color.blue : Color.gray.opacity(0.3))
                .foregroundColor(selectedTool == tool ? .white : .primary)
                .cornerRadius(8)
            }
        }
    }
}

// 親View
struct ToolbarContainerView: View {
    @State private var currentTool = "pencil"
    
    var body: some View {
        VStack {
            Text("選択中: \(currentTool)")
            ToolSelectorView(selectedTool: /* ??? */)
        }
    }
}

// ============================================
// MARK: - 問題4: ObservableObjectの作成 (MEDIUM)
// ============================================

/*
 🎯 課題:
 共有可能な状態を持つクラスを作成してください
 
 💡 ヒント:
 - ObservableObject プロトコルに準拠
 - 変更を通知するプロパティには @Published をつける
*/

class DrawingSettings: /* ??? */ {
    /* ??? */ var brushSize: Double = 5.0
    /* ??? */ var opacity: Double = 1.0
    /* ??? */ var colorName: String = "black"
}

// ============================================
// MARK: - 問題5: @StateObjectでオブジェクトを作成 (MEDIUM)
// ============================================

/*
 🎯 課題:
 ObservableObjectを作成して使用するViewを完成させてください
 
 💡 ヒント:
 - オブジェクトを作成するViewでは @StateObject を使用
 - $プレフィックスでBindingを取得
*/

struct SettingsView: View {
    /* ??? */ private var settings = DrawingSettings()
    
    var body: some View {
        VStack(spacing: 20) {
            Text("ブラシサイズ: \(Int(settings.brushSize))")
            Slider(value: $settings.brushSize, in: 1...20)
            
            Text("不透明度: \(Int(settings.opacity * 100))%")
            Slider(value: $settings.opacity, in: 0...1)
            
            Text("色: \(settings.colorName)")
        }
        .padding()
    }
}

// ============================================
// MARK: - 問題6: @ObservedObjectで受け取る (MEDIUM)
// ============================================

/*
 🎯 課題:
 親から渡されたObservableObjectを使用するViewを完成させてください
 
 💡 ヒント:
 - 作成元以外では @ObservedObject を使用
 - 参照を受け取るだけなので、新しいオブジェクトは作らない
*/

struct BrushPreviewView: View {
    /* ??? */ var settings: DrawingSettings
    
    var body: some View {
        Circle()
            .fill(Color(settings.colorName == "black" ? .black : .blue))
            .frame(width: settings.brushSize * 4, height: settings.brushSize * 4)
            .opacity(settings.opacity)
    }
}

struct CombinedSettingsView: View {
    @StateObject private var settings = DrawingSettings()
    
    var body: some View {
        VStack {
            BrushPreviewView(settings: settings)
            
            Slider(value: $settings.brushSize, in: 1...20)
            Slider(value: $settings.opacity, in: 0...1)
        }
        .padding()
    }
}

// ============================================
// MARK: - 問題7: 条件に応じたUI表示 (CHALLENGE)
// ============================================

/*
 🎯 課題:
 @Stateを使って、条件に応じてUIを切り替えてください
 
 💡 ヒント:
 - if文やswitch文でViewを条件分岐できる
 - 三項演算子も使える
*/

struct ConditionalView: View {
    @State private var showDetails = false
    
    var body: some View {
        VStack(spacing: 20) {
            Button(showDetails ? "詳細を隠す" : "詳細を表示") {
                /* ??? */  // showDetailsを切り替える
            }
            
            if /* ??? */ {
                VStack {
                    Text("詳細情報")
                        .font(.headline)
                    Text("ここに詳細が表示されます")
                }
                .padding()
                .background(Color.gray.opacity(0.2))
                .cornerRadius(8)
            }
        }
    }
}

// ============================================
// MARK: - 問題8: シートの表示制御 (CHALLENGE)
// ============================================

/*
 🎯 課題:
 @Stateでシート（モーダル）の表示を制御してください
 
 💡 ヒント:
 - .sheet(isPresented: $変数) { 内容 }
 - Bool型の@Stateでシートの表示/非表示を管理
*/

struct SheetExampleView: View {
    @State private var showingSheet = false
    
    var body: some View {
        Button("設定を開く") {
            /* ??? */  // showingSheetをtrueに
        }
        .sheet(isPresented: /* ??? */) {
            VStack {
                Text("設定画面")
                    .font(.title)
                Button("閉じる") {
                    showingSheet = false
                }
            }
            .padding()
        }
    }
}

// ============================================
// MARK: - プレビュー
// ============================================

#Preview("Counter") {
    CounterView()
}

#Preview("Toggle") {
    ToggleView()
}

#Preview("Toolbar Container") {
    ToolbarContainerView()
}

#Preview("Settings") {
    SettingsView()
}

#Preview("Combined Settings") {
    CombinedSettingsView()
}

#Preview("Conditional") {
    ConditionalView()
}

#Preview("Sheet Example") {
    SheetExampleView()
}

// ============================================
// 🎉 お疲れ様でした！
// ============================================
//
// 全ての問題が解けたら、Exercise07_Answer.swift で
// 答え合わせをしてください。
//
// 次は Lesson 08: UIKit連携 に進みましょう！
// ============================================
