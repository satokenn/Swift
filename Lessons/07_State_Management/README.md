# Lesson 07: 状態管理 📊

このレッスンでは、SwiftUIの状態管理について学びます。

## 📖 このレッスンで学ぶこと

- @State
- @Binding
- @ObservableObject と @Published
- @EnvironmentObject
- 状態管理のベストプラクティス

---

## 状態管理とは

SwiftUIは**データ駆動**のUIフレームワークです。データが変わるとUIが自動的に更新されます。

```
データ変更 → SwiftUIが検知 → UIを再描画
```

---

## @State

**View内で値を保持し、変更を追跡する**ためのプロパティラッパーです。

```swift
struct CounterView: View {
    @State private var count = 0
    
    var body: some View {
        VStack {
            Text("カウント: \(count)")
            Button("増やす") {
                count += 1  // 変更するとUIが更新される
            }
        }
    }
}
```

### ポイント

- 値が変わるとViewが再描画される
- `private`をつけるのがベストプラクティス
- そのView内でのみ使用する単純な値に適している

---

## @Binding

**親Viewから渡された値への参照**を保持します。

### 親View

```swift
struct ParentView: View {
    @State private var isOn = false
    
    var body: some View {
        ChildView(isOn: $isOn)  // $をつけてBindingを渡す
    }
}
```

### 子View

```swift
struct ChildView: View {
    @Binding var isOn: Bool  // 親の値への参照
    
    var body: some View {
        Toggle("オン/オフ", isOn: $isOn)
    }
}
```

> 💡 `$`をつけると、`@State`から`Binding`を取得できます。

---

## @ObservableObject と @Published

**複数のViewで共有する複雑な状態**を管理します。

### モデルクラス

```swift
class DrawingState: ObservableObject {
    @Published var strokeCount = 0
    @Published var currentTool = "pencil"
    
    func addStroke() {
        strokeCount += 1
    }
}
```

### Viewでの使用

```swift
struct CanvasView: View {
    @StateObject private var state = DrawingState()
    
    var body: some View {
        VStack {
            Text("ストローク数: \(state.strokeCount)")
            Button("描画") {
                state.addStroke()
            }
        }
    }
}
```

### @StateObject vs @ObservedObject

| プロパティラッパー | 用途 |
|------------------|------|
| `@StateObject` | オブジェクトを**作成**するView |
| `@ObservedObject` | オブジェクトを**受け取る**View |

```swift
// 作成するView
struct ParentView: View {
    @StateObject private var state = DrawingState()
    
    var body: some View {
        ChildView(state: state)
    }
}

// 受け取るView
struct ChildView: View {
    @ObservedObject var state: DrawingState
    
    var body: some View {
        Text("ストローク: \(state.strokeCount)")
    }
}
```

---

## @EnvironmentObject

**View階層全体で共有する**状態を管理します。

### モデル

```swift
class AppSettings: ObservableObject {
    @Published var isDarkMode = false
    @Published var fontSize: CGFloat = 16
}
```

### 親Viewで注入

```swift
@main
struct MyApp: App {
    @StateObject private var settings = AppSettings()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(settings)
        }
    }
}
```

### 子孫Viewで使用

```swift
struct SettingsView: View {
    @EnvironmentObject var settings: AppSettings
    
    var body: some View {
        Toggle("ダークモード", isOn: $settings.isDarkMode)
    }
}
```

---

## コードリーディング 📖

以下は、SecHac4A-ArtProjectの状態管理の**簡略版**です。

```swift
/// 描画状態を管理するクラス
class CanvasState: ObservableObject {
    /// 現在選択中のツール
    @Published var selectedTool: String = "pencil"
    
    /// 描画履歴
    @Published var strokeHistory: [StrokeData] = []
    
    /// アンドゥ可能かどうか
    var canUndo: Bool {
        !strokeHistory.isEmpty
    }
    
    /// ストロークを追加
    func addStroke(_ stroke: StrokeData) {
        strokeHistory.append(stroke)
    }
    
    /// 最後のストロークを取り消し
    func undo() {
        guard canUndo else { return }
        strokeHistory.removeLast()
    }
}

/// メインのキャンバスView
struct CanvasContainerView: View {
    @StateObject private var canvasState = CanvasState()
    
    var body: some View {
        VStack {
            // ツールバー
            ToolbarView(selectedTool: $canvasState.selectedTool)
            
            // キャンバス
            DrawingCanvasView()
                .environmentObject(canvasState)
            
            // 下部のコントロール
            HStack {
                Button("Undo") {
                    canvasState.undo()
                }
                .disabled(!canvasState.canUndo)
            }
        }
    }
}

/// ツールバーView
struct ToolbarView: View {
    @Binding var selectedTool: String
    
    var body: some View {
        HStack {
            ForEach(["pencil", "marker", "eraser"], id: \.self) { tool in
                Button(tool) {
                    selectedTool = tool
                }
                .foregroundColor(selectedTool == tool ? .blue : .gray)
            }
        }
    }
}
```

### 🔍 リーディング課題

1. `CanvasState`クラスはどのプロトコルに準拠していますか？なぜ必要ですか？
2. `@Published`がついているプロパティは何個ありますか？
3. `canUndo`に`@Published`がついていない理由は何でしょう？
4. `ToolbarView`は`@Binding`を使っています。なぜ`@State`ではなく`@Binding`を使うのですか？
5. `DrawingCanvasView`には`.environmentObject`で状態を渡しています。`ToolbarView`と違う方法を使っている理由は何でしょう？

---

## 演習問題 💪

[Exercise07_State.swift](./Exercise07_State.swift)を開いて、穴埋め問題に挑戦してください！

---

## 次のステップ

このレッスンを終えたら、[Lesson 08: UIKit連携](../08_UIKit_Integration/)に進みましょう！
