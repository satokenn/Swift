# Lesson 08: UIKit連携 🔗

このレッスンでは、SwiftUIとUIKitを連携させる方法について学びます。これはSecHac4A-ArtProjectで使用されている重要なテクニックです。

## 📖 このレッスンで学ぶこと

- UIViewRepresentable
- Coordinatorパターン
- PencilKitとの連携
- UIKitのイベントをSwiftUIに伝える

---

## なぜUIKitが必要？

SwiftUIは素晴らしいフレームワークですが、すべてのApple APIをカバーしているわけではありません。

| 機能 | SwiftUI | UIKit |
|------|---------|-------|
| PencilKit（描画） | ❌ | ✅ |
| MapKit（高度な機能） | △ | ✅ |
| WebKit | △ | ✅ |
| カメラUI | ❌ | ✅ |

SecHac4A-ArtProjectでは、Apple Pencilの描画にPencilKitを使用するため、UIKitとの連携が必須です。

---

## UIViewRepresentable

**UIKitのViewをSwiftUIで使う**ためのプロトコルです。

### 基本構造

```swift
struct MyUIKitView: UIViewRepresentable {
    // UIKitのViewを作成
    func makeUIView(context: Context) -> UIViewの型 {
        return 作成したView
    }
    
    // Viewを更新
    func updateUIView(_ uiView: UIViewの型, context: Context) {
        // SwiftUIの状態が変わったときに呼ばれる
    }
}
```

### シンプルな例：UILabel

```swift
struct UILabelView: UIViewRepresentable {
    var text: String
    
    func makeUIView(context: Context) -> UILabel {
        let label = UILabel()
        label.textAlignment = .center
        return label
    }
    
    func updateUIView(_ uiView: UILabel, context: Context) {
        uiView.text = text
    }
}

// SwiftUIで使用
struct ContentView: View {
    var body: some View {
        UILabelView(text: "UIKitのラベル")
            .frame(height: 50)
    }
}
```

---

## Coordinatorパターン

**UIKitのデリゲート・イベントをSwiftUIに伝える**ための仕組みです。

### なぜ必要？

UIKitでは「デリゲート」パターンを使ってイベントを通知します。

```swift
// UIKitの例
textField.delegate = self  // デリゲートを設定

// UITextFieldDelegateプロトコル
func textFieldDidEndEditing(_ textField: UITextField) {
    // 入力完了時の処理
}
```

SwiftUIの構造体はデリゲートになれないため、**Coordinator**クラスを使います。

### 構造

```swift
struct MyTextField: UIViewRepresentable {
    @Binding var text: String
    
    // Coordinatorを作成
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    func makeUIView(context: Context) -> UITextField {
        let textField = UITextField()
        textField.delegate = context.coordinator  // ← Coordinatorをデリゲートに
        return textField
    }
    
    func updateUIView(_ uiView: UITextField, context: Context) {
        uiView.text = text
    }
    
    // Coordinatorクラス
    class Coordinator: NSObject, UITextFieldDelegate {
        var parent: MyTextField
        
        init(_ parent: MyTextField) {
            self.parent = parent
        }
        
        func textFieldDidEndEditing(_ textField: UITextField) {
            parent.text = textField.text ?? ""
        }
    }
}
```

---

## PencilKitとの連携

SecHac4A-ArtProjectで使われている実際のパターンです。

### PKCanvasViewとは

- Apple Pencilで描画できるUIKitのView
- `PKDrawing`で描画データを取得
- `PKToolPicker`でツールを選択

### 基本的な実装

```swift
import PencilKit

struct PencilCanvasView: UIViewRepresentable {
    @Binding var drawing: PKDrawing
    
    func makeUIView(context: Context) -> PKCanvasView {
        let canvas = PKCanvasView()
        canvas.drawing = drawing
        canvas.delegate = context.coordinator
        canvas.tool = PKInkingTool(.pen, color: .black, width: 5)
        return canvas
    }
    
    func updateUIView(_ uiView: PKCanvasView, context: Context) {
        uiView.drawing = drawing
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator: NSObject, PKCanvasViewDelegate {
        var parent: PencilCanvasView
        
        init(_ parent: PencilCanvasView) {
            self.parent = parent
        }
        
        func canvasViewDrawingDidChange(_ canvasView: PKCanvasView) {
            parent.drawing = canvasView.drawing
        }
    }
}
```

---

## コードリーディング 📖

以下は、SecHac4A-ArtProjectの`PencilCanvasView`の**簡略版**です。

```swift
import SwiftUI
import PencilKit

/// PencilKitのキャンバスをSwiftUIで使うためのラッパー
struct PencilCanvasView: UIViewRepresentable {
    /// 描画データへのバインディング
    @Binding var drawing: PKDrawing
    
    /// ツールピッカーを表示するかどうか
    var showToolPicker: Bool
    
    /// 描画が変更されたときに呼ばれるコールバック
    var onDrawingChanged: ((PKDrawing) -> Void)?
    
    func makeUIView(context: Context) -> PKCanvasView {
        let canvas = PKCanvasView()
        canvas.drawing = drawing
        canvas.delegate = context.coordinator
        canvas.drawingPolicy = .anyInput
        
        // ツールピッカーの設定
        if showToolPicker {
            let toolPicker = PKToolPicker()
            toolPicker.setVisible(true, forFirstResponder: canvas)
            toolPicker.addObserver(canvas)
            canvas.becomeFirstResponder()
            
            // Coordinatorにツールピッカーを保持
            context.coordinator.toolPicker = toolPicker
        }
        
        return canvas
    }
    
    func updateUIView(_ uiView: PKCanvasView, context: Context) {
        // 外部から描画データが変更された場合のみ更新
        if uiView.drawing != drawing {
            uiView.drawing = drawing
        }
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator: NSObject, PKCanvasViewDelegate {
        var parent: PencilCanvasView
        var toolPicker: PKToolPicker?
        
        init(_ parent: PencilCanvasView) {
            self.parent = parent
        }
        
        func canvasViewDrawingDidChange(_ canvasView: PKCanvasView) {
            // SwiftUIの状態を更新
            parent.drawing = canvasView.drawing
            
            // コールバックを呼び出し
            parent.onDrawingChanged?(canvasView.drawing)
        }
    }
}
```

### 🔍 リーディング課題

1. このViewはどのプロトコルに準拠していますか？
2. `makeUIView`と`updateUIView`はそれぞれいつ呼ばれますか？
3. `Coordinator`クラスは何のためにありますか？
4. `toolPicker`を`Coordinator`に保持している理由は何でしょう？（ヒント: 参照が保持されないと消えてしまう）
5. `canvasViewDrawingDidChange`メソッドは何をトリガーに呼ばれますか？
6. `onDrawingChanged`コールバックはどのように使われていますか？

---

## 演習問題 💪

[Exercise08_UIViewRepresentable.swift](./Exercise08_UIViewRepresentable.swift)を開いて、穴埋め問題に挑戦してください！

---

## 🎉 おめでとうございます！

これで全てのレッスンが完了しました。

### 学んだこと

1. **Swift基礎**: 変数、定数、基本型
2. **関数とクロージャ**: 関数定義、クロージャの使い方
3. **構造体とクラス**: カスタム型の作成
4. **プロトコルと拡張**: インターフェースの定義
5. **オプショナル**: nilの安全な扱い方
6. **SwiftUI基礎**: 宣言的UIの基本
7. **状態管理**: @State, @Binding, @ObservableObject
8. **UIKit連携**: UIViewRepresentable, Coordinator

これらの知識を使って、SecHac4A-ArtProjectのコードを読んでみましょう！
