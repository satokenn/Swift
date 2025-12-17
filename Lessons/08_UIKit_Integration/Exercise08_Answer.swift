// ============================================
// 📚 Lesson 08: UIKit連携 - 解答
// ============================================
//
// ⚠️ 注意: 自力で解いてから見ることをお勧めします！
//
// ============================================

import SwiftUI
import UIKit

// ============================================
// MARK: - 問題1: 基本的なUIViewRepresentable
// ============================================

struct SimpleLabelView: UIViewRepresentable {
    var text: String
    
    func makeUIView(context: Context) -> UILabel {
        let label = UILabel()
        label.textAlignment = .center
        label.font = .systemFont(ofSize: 20, weight: .bold)
        return label
    }
    
    func updateUIView(_ uiView: UILabel, context: Context) {
        uiView.text = text
    }
}

// ============================================
// MARK: - 問題2: 型エイリアスの変わりに直接指定
// ============================================

struct ProgressBarView: UIViewRepresentable {
    var progress: Float
    
    func makeUIView(context: Context) -> UIProgressView {
        let progressView = UIProgressView(progressViewStyle: .bar)
        progressView.tintColor = .systemBlue
        return progressView
    }
    
    func updateUIView(_ uiView: UIProgressView, context: Context) {
        uiView.progress = progress
    }
}

// ============================================
// MARK: - 問題3: Contextの使用
// ============================================

struct ColoredBoxView: UIViewRepresentable {
    var backgroundColor: UIColor
    
    func makeUIView(context: Context) -> UIView {
        let view = UIView()
        view.layer.cornerRadius = 10
        return view
    }
    
    func updateUIView(_ uiView: UIView, context: Context) {
        uiView.backgroundColor = backgroundColor
    }
}

// ============================================
// MARK: - 問題4: Coordinatorの基本
// ============================================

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
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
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
// MARK: - 問題5: デリゲートの実装
// ============================================

struct CustomTextField: UIViewRepresentable {
    @Binding var text: String
    var placeholder: String
    
    func makeUIView(context: Context) -> UITextField {
        let textField = UITextField()
        textField.placeholder = placeholder
        textField.borderStyle = .roundedRect
        textField.delegate = context.coordinator
        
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
    
    class Coordinator: NSObject, UITextFieldDelegate {
        var parent: CustomTextField
        
        init(_ parent: CustomTextField) {
            self.parent = parent
        }
        
        @objc func textChanged(_ textField: UITextField) {
            parent.text = textField.text ?? ""
        }
        
        func textFieldShouldReturn(_ textField: UITextField) -> Bool {
            textField.resignFirstResponder()
            return true
        }
    }
}

// ============================================
// MARK: - 問題6: 複雑なUIViewRepresentable
// ============================================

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
            uiView.startAnimating()
        } else {
            uiView.stopAnimating()
        }
    }
}

// ============================================
// MARK: - 問題7: Coordinatorでの状態保持
// ============================================

struct AutoRefreshView: UIViewRepresentable {
    @Binding var refreshCount: Int
    
    func makeUIView(context: Context) -> UILabel {
        let label = UILabel()
        label.textAlignment = .center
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
        var timer: Timer?
        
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
