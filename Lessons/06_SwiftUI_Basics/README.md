# Lesson 06: SwiftUI基礎 🎨

このレッスンでは、SwiftUIフレームワークの基本について学びます。

## 📖 このレッスンで学ぶこと

- SwiftUIとは
- Viewプロトコル
- 基本的なUI要素（Text, Button, Image）
- レイアウト（VStack, HStack, ZStack）
- モディファイア

---

## SwiftUIとは

SwiftUIは、Appleが2019年に発表した**宣言的UI**フレームワークです。

### 宣言的 vs 命令的

| 命令的（UIKit） | 宣言的（SwiftUI） |
|----------------|------------------|
| 「ラベルを作って、テキストを設定して、色を変えて...」 | 「こういうUIが欲しい」 |
| 手順を細かく指示 | 最終的な結果を宣言 |

```swift
// SwiftUIの例（宣言的）
Text("Hello, World!")
    .font(.title)
    .foregroundColor(.blue)
```

---

## Viewプロトコル

SwiftUIのすべてのUIコンポーネントは`View`プロトコルに準拠します。

### 基本構造

```swift
struct MyView: View {
    var body: some View {
        // UIの定義
        Text("Hello!")
    }
}
```

- `body`プロパティでUIの内容を返します
- `some View`は「何かのView型」という意味です

---

## 基本的なUI要素

### Text（テキスト）

```swift
Text("こんにちは、SwiftUI!")
    .font(.title)           // フォントサイズ
    .fontWeight(.bold)      // 太さ
    .foregroundColor(.blue) // 文字色
```

### Button（ボタン）

```swift
Button("クリック") {
    print("ボタンが押されました")
}
.padding()
.background(Color.blue)
.foregroundColor(.white)
.cornerRadius(10)
```

### Image（画像）

```swift
Image(systemName: "pencil.tip")  // SFシンボル
    .font(.largeTitle)
    .foregroundColor(.orange)
```

---

## レイアウト

### VStack（縦に並べる）

```swift
VStack {
    Text("上")
    Text("中")
    Text("下")
}
```

### HStack（横に並べる）

```swift
HStack {
    Text("左")
    Text("中")
    Text("右")
}
```

### ZStack（重ねる）

```swift
ZStack {
    Color.blue       // 背景
    Text("手前の文字")  // 前面
}
```

### 組み合わせ

```swift
VStack {
    HStack {
        Text("左上")
        Spacer()  // 空白を作る
        Text("右上")
    }
    Spacer()
    Text("下")
}
```

---

## モディファイア

Viewの見た目や動作を変更するメソッドです。

```swift
Text("Hello")
    .font(.title)           // フォント
    .padding()              // 余白
    .background(Color.yellow) // 背景色
    .cornerRadius(10)       // 角丸
    .shadow(radius: 5)      // 影
```

> 💡 モディファイアは順番が重要です！`padding`の前に`background`を置くと結果が変わります。

---

## コードリーディング 📖

以下は、SecHac4A-ArtProjectの`ContentView`の**簡略版**です。
SwiftUIの構造を読み取ってみましょう。

```swift
import SwiftUI

struct ContentView: View {
    @State private var showingExportSheet = false
    @State private var currentTool = "pencil"
    
    var body: some View {
        VStack(spacing: 0) {
            // ツールバー
            HStack {
                ForEach(["pencil", "marker", "eraser"], id: \.self) { tool in
                    Button(action: {
                        currentTool = tool
                    }) {
                        Image(systemName: toolIcon(for: tool))
                            .font(.title2)
                            .foregroundColor(currentTool == tool ? .blue : .gray)
                    }
                    .padding(.horizontal)
                }
                
                Spacer()
                
                Button("エクスポート") {
                    showingExportSheet = true
                }
            }
            .padding()
            
            // キャンバス領域
            CanvasContainerView()
        }
        .sheet(isPresented: $showingExportSheet) {
            ExportView()
        }
    }
    
    func toolIcon(for tool: String) -> String {
        switch tool {
        case "pencil": return "pencil.tip"
        case "marker": return "highlighter"
        case "eraser": return "eraser"
        default: return "questionmark"
        }
    }
}
```

### 🔍 リーディング課題

1. このViewでは何個の`@State`プロパティを使っていますか？それぞれ何を管理していますか？
2. `VStack(spacing: 0)`の`spacing: 0`は何を意味しますか？
3. `ForEach`は何をしていますか？
4. `$showingExportSheet`の`$`は何を意味しますか？（この記号は@Stateと関係があります）
5. `.sheet(isPresented:)`モディファイアは何をしますか？

---

## 演習問題 💪

[Exercise06_Views.swift](./Exercise06_Views.swift)を開いて、穴埋め問題に挑戦してください！

---

## 次のステップ

このレッスンを終えたら、[Lesson 07: 状態管理](../07_State_Management/)に進みましょう！
