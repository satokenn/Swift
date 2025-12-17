// ============================================
// 📚 Lesson 08: UIKit連携 - 演習問題
// ============================================
//
// このファイルには穴埋め形式の問題があります。
// 「/* ??? */」の部分を正しいコードに置き換えてください。
//
// 💡 ヒントはコメントに書いてあります
// 📖 答えは Exercise08_Answer.swift にあります
//
// ⚠️ 注意: このファイルはXcodeプロジェクト内で実行してください
//
// ============================================

import SwiftUI
import UIKit

// ============================================
// MARK: - 問題1: 基本的なUIViewRepresentable (EASY)
// ============================================

/*
 🎯 課題:
 UILabelをSwiftUIで使えるようにラップしてください
 
 💡 ヒント:
 - UIViewRepresentable プロトコルに準拠
 - makeUIView と updateUIView を実装
*/

struct SimpleLabelView: /* ??? */ {
    var text: String
    
    func makeUIView(context: Context) -> UILabel {
        let label = UILabel()
        label.textAlignment = .center
        label.font = .systemFont(ofSize: 20, weight: .bold)
        return label
    }
    
    func updateUIView(_ uiView: UILabel, context: Context) {
        uiView.text = /* ??? */
    }
}

// ============================================
// MARK: - 問題2: 型エイリアスの変わりに直接指定 (EASY)
// ============================================

/*
 🎯 課題:
 UIProgressViewをSwiftUIで使えるようにラップしてください
 
 💡 ヒント:
 - UIProgressViewはプログレスバーを表示するUIKit View
 - progress プロパティで進捗を設定（0.0〜1.0）
*/

struct ProgressBarView: UIViewRepresentable {
    var progress: Float
    
    func makeUIView(context: Context) -> /* ??? */ {
        let progressView = UIProgressView(progressViewStyle: .bar)
        progressView.tintColor = .systemBlue
        return progressView
    }
    
    func updateUIView(_ uiView: UIProgressView, context: Context) {
        uiView.progress = progress
    }
}

// ============================================
// MARK: - 問題3: Contextの使用 (MEDIUM)
// ============================================

/*
 🎯 課題:
 SwiftUIの背景色に合わせてUIViewの背景色を設定してください
 
 💡 ヒント:
 - context.environmentにはSwiftUIの環境値が含まれています
 - ただしこの問題では単純にプロパティから色を受け取ります
*/

struct ColoredBoxView: UIViewRepresentable {
    var backgroundColor: UIColor
    
    func makeUIView(context: Context) -> UIView {
        let view = UIView()
        view.layer.cornerRadius = 10
        return view
    }
    
    func updateUIView(_ uiView: UIView, context: Context) {
        uiView.backgroundColor = /* ??? */
    }
}

// ============================================
// MARK: - 問題4: Coordinatorの基本 (MEDIUM)
// ============================================

/*
 🎯 課題:
 Coordinatorを作成してデリゲートパターンに対応してください
 
 💡 ヒント:
 - makeCoordinator() でCoordinatorを作成
 - Coordinatorクラスを内部に定義
*/

struct TappableView: UIViewRepresentable {
    var onTap: () -> Void
    
    func makeUIView(context: Context) -> UIView {
        let view = UIView()
        view.backgroundColor = .systemBlue
        
        let tapGesture = UITapGestureRecognizer(
            target: context.coordinator,
            action: #selector(Coordinator.handleTap)
        )
        view.addGestureRecognizer(tapGesture)
        
        return view
    }
    
    func updateUIView(_ uiView: UIView, context: Context) {}
    
    // Coordinatorを作成するメソッド
    func makeCoordinator() -> Coordinator {
        /* ??? */
    }
    
    // Coordinatorクラス
    class Coordinator: NSObject {
        var parent: TappableView
        
        init(_ parent: TappableView) {
            self.parent = parent
        }
        
        @objc func handleTap() {
            parent.onTap()
        }
    }
}

// ============================================
// MARK: - 問題5: デリゲートの実装 (MEDIUM)
// ============================================

/*
 🎯 課題:
 UITextFieldのデリゲートを実装してください
 テキストが変更されたらBindingを更新します
 
 💡 ヒント:
 - CoordinatorがUITextFieldDelegateに準拠
 - textFieldDidChangeSelectionで変更を検知
*/

struct CustomTextField: UIViewRepresentable {
    @Binding var text: String
    var placeholder: String
    
    func makeUIView(context: Context) -> UITextField {
        let textField = UITextField()
        textField.placeholder = placeholder
        textField.borderStyle = .roundedRect
        textField.delegate = context.coordinator
        
        // テキスト変更を検知するためのターゲット追加
        textField.addTarget(
            context.coordinator,
            action: #selector(Coordinator.textChanged(_:)),
            for: .editingChanged
        )
        
        return textField
    }
    
    func updateUIView(_ uiView: UITextField, context: Context) {
        uiView.text = text
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator: NSObject, /* ??? */ {
        var parent: CustomTextField
        
        init(_ parent: CustomTextField) {
            self.parent = parent
        }
        
        @objc func textChanged(_ textField: UITextField) {
            parent.text = textField.text ?? ""
        }
        
        // デリゲートメソッド（リターンキーでキーボードを閉じる）
        func textFieldShouldReturn(_ textField: UITextField) -> Bool {
            textField.resignFirstResponder()
            return true
        }
    }
}

// ============================================
// MARK: - 問題6: 複雑なUIViewRepresentable (CHALLENGE)
// ============================================

/*
 🎯 課題:
 UIActivityIndicatorViewをラップして、
 isAnimatingプロパティで制御できるようにしてください
 
 💡 ヒント:
 - isAnimating が true なら startAnimating()
 - isAnimating が false なら stopAnimating()
*/

struct LoadingIndicatorView: UIViewRepresentable {
    var isAnimating: Bool
    var style: UIActivityIndicatorView.Style = .medium
    
    func makeUIView(context: Context) -> UIActivityIndicatorView {
        let indicator = UIActivityIndicatorView(style: style)
        indicator.hidesWhenStopped = true
        return indicator
    }
    
    func updateUIView(_ uiView: UIActivityIndicatorView, context: Context) {
        if isAnimating {
            /* ??? */
        } else {
            /* ??? */
        }
    }
}

// ============================================
// MARK: - 問題7: Coordinatorでの状態保持 (CHALLENGE)
// ============================================

/*
 🎯 課題:
 Coordinatorで追加のオブジェクト（タイマーなど）を保持してください
 
 💡 ヒント:
 - CoordinatorにプロパティとしてUIKitのオブジェクトを保持
 - deinitでクリーンアップ
*/

struct AutoRefreshView: UIViewRepresentable {
    @Binding var refreshCount: Int
    
    func makeUIView(context: Context) -> UILabel {
        let label = UILabel()
        label.textAlignment = .center
        
        // タイマーを開始（Coordinatorで保持）
        context.coordinator.startTimer()
        
        return label
    }
    
    func updateUIView(_ uiView: UILabel, context: Context) {
        uiView.text = "リフレッシュ回数: \(refreshCount)"
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator {
        var parent: AutoRefreshView
        /* ??? */  // Timer?型のプロパティを追加
        
        init(_ parent: AutoRefreshView) {
            self.parent = parent
        }
        
        func startTimer() {
            timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
                self?.parent.refreshCount += 1
            }
        }
        
        deinit {
            timer?.invalidate()
        }
    }
}

// ============================================
// MARK: - デモView
// ============================================

struct DemoView: View {
    @State private var text = ""
    @State private var refreshCount = 0
    @State private var isLoading = true
    
    var body: some View {
        VStack(spacing: 20) {
            SimpleLabelView(text: "Hello from UIKit!")
                .frame(height: 50)
            
            ProgressBarView(progress: 0.7)
                .frame(height: 10)
                .padding(.horizontal)
            
            ColoredBoxView(backgroundColor: .systemOrange)
                .frame(height: 100)
                .padding(.horizontal)
            
            TappableView {
                print("タップされました！")
            }
            .frame(height: 60)
            .padding(.horizontal)
            
            CustomTextField(text: $text, placeholder: "入力してください")
                .frame(height: 44)
                .padding(.horizontal)
            
            Text("入力: \(text)")
            
            LoadingIndicatorView(isAnimating: isLoading, style: .large)
            
            Button(isLoading ? "停止" : "開始") {
                isLoading.toggle()
            }
        }
        .padding()
    }
}

#Preview {
    DemoView()
}

// ============================================
// 🎉 お疲れ様でした！
// ============================================
//
// 全ての問題が解けたら、Exercise08_Answer.swift で
// 答え合わせをしてください。
//
// これで全てのレッスンが完了です！
// SecHac4A-ArtProjectのコードを読んでみましょう！
// ============================================
