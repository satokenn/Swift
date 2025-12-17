// ============================================
// 📚 Lesson 07: 状態管理 - 解答
// ============================================
//
// ⚠️ 注意: 自力で解いてから見ることをお勧めします！
//
// ============================================

import SwiftUI

// ============================================
// MARK: - 問題1: @Stateの基本
// ============================================

struct CounterView: View {
    @State private var count = 0
    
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
// MARK: - 問題2: @Stateでトグル
// ============================================

struct ToggleView: View {
    @State private var isEnabled = false
    
    var body: some View {
        VStack {
            Toggle("機能を有効にする", isOn: $isEnabled)
                .padding()
            
            Text(isEnabled ? "有効" : "無効")
                .foregroundColor(isEnabled ? .green : .red)
        }
    }
}

// ============================================
// MARK: - 問題3: @Bindingを受け取る
// ============================================

struct ToolSelectorView: View {
    @Binding var selectedTool: String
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

struct ToolbarContainerView: View {
    @State private var currentTool = "pencil"
    
    var body: some View {
        VStack {
            Text("選択中: \(currentTool)")
            ToolSelectorView(selectedTool: $currentTool)
        }
    }
}

// ============================================
// MARK: - 問題4: ObservableObjectの作成
// ============================================

class DrawingSettings: ObservableObject {
    @Published var brushSize: Double = 5.0
    @Published var opacity: Double = 1.0
    @Published var colorName: String = "black"
}

// ============================================
// MARK: - 問題5: @StateObjectでオブジェクトを作成
// ============================================

struct SettingsView: View {
    @StateObject private var settings = DrawingSettings()
    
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
// MARK: - 問題6: @ObservedObjectで受け取る
// ============================================

struct BrushPreviewView: View {
    @ObservedObject var settings: DrawingSettings
    
    var body: some View {
        Circle()
            .fill(Color(settings.colorName == "black" ? .black : .blue))
            .frame(width: settings.brushSize * 4, height: settings.brushSize * 4)
            .opacity(settings.opacity)
    }
}

// ============================================
// MARK: - 問題7: 条件に応じたUI表示
// ============================================

struct ConditionalView: View {
    @State private var showDetails = false
    
    var body: some View {
        VStack(spacing: 20) {
            Button(showDetails ? "詳細を隠す" : "詳細を表示") {
                showDetails.toggle()
                // または: showDetails = !showDetails
            }
            
            if showDetails {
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
// MARK: - 問題8: シートの表示制御
// ============================================

struct SheetExampleView: View {
    @State private var showingSheet = false
    
    var body: some View {
        Button("設定を開く") {
            showingSheet = true
        }
        .sheet(isPresented: $showingSheet) {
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
