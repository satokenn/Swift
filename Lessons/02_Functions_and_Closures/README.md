# Lesson 02: 関数とクロージャ 🔧

このレッスンでは、Swiftの関数とクロージャについて学びます。

## 📖 このレッスンで学ぶこと

- 関数の定義と呼び出し
- パラメータと戻り値
- デフォルト引数
- クロージャの基本

---

## 関数の基本

関数は、特定の処理をまとめて再利用できるようにしたものです。

### 関数の定義

```swift
func 関数名(引数名: 型) -> 戻り値の型 {
    // 処理
    return 戻り値
}
```

### 簡単な例

```swift
// 挨拶を返す関数
func greet(name: String) -> String {
    return "こんにちは、\(name)さん！"
}

// 呼び出し
let message = greet(name: "太郎")
print(message)  // こんにちは、太郎さん！
```

---

## パラメータの種類

### 複数のパラメータ

```swift
func add(a: Int, b: Int) -> Int {
    return a + b
}

let result = add(a: 5, b: 3)  // 8
```

### 外部名と内部名

```swift
func greet(to name: String) -> String {
    return "Hello, \(name)!"
}

// 呼び出し時は「to」を使う
let message = greet(to: "World")
```

### デフォルト値

```swift
func createEvent(type: String, priority: Int = 1) -> String {
    return "Event: \(type), Priority: \(priority)"
}

// priorityを省略できる
let event1 = createEvent(type: "draw")           // Priority: 1
let event2 = createEvent(type: "export", priority: 5)  // Priority: 5
```

---

## 戻り値がない関数

`Void`または省略で、戻り値なしの関数を定義できます。

```swift
func logMessage(_ message: String) {
    print("[LOG] \(message)")
}

logMessage("アプリが起動しました")
```

> 💡 `_`を使うと、呼び出し時にラベルを省略できます。

---

## クロージャ

クロージャは、名前のない関数（無名関数）です。変数に代入したり、他の関数に渡したりできます。

### クロージャの基本構文

```swift
{ (引数) -> 戻り値の型 in
    処理
}
```

### 例：変数に代入

```swift
let double = { (number: Int) -> Int in
    return number * 2
}

let result = double(5)  // 10
```

### 省略記法

Swiftでは、クロージャを短く書く方法がいくつかあります。

```swift
// 完全な形
let numbers = [1, 2, 3, 4, 5]
let doubled = numbers.map({ (n: Int) -> Int in
    return n * 2
})

// 型推論を使う
let doubled2 = numbers.map({ n in n * 2 })

// さらに短く（$0で最初の引数を参照）
let doubled3 = numbers.map { $0 * 2 }
```

---

## コードリーディング 📖

以下は、SecHac4A-ArtProjectの`PencilEventLogger`の**簡略版**です。
ログを送信する関数の構造を読み取ってみましょう。

```swift
class PencilEventLogger {
    
    // APIクライアント（ネットワーク通信用）
    private let apiClient: APIClient
    
    // オフラインストア（ローカル保存用）
    private let offlineStore: OfflineLogStore
    
    /// ログイベントを送信する
    /// - Parameters:
    ///   - event: 送信するイベント
    ///   - completion: 完了時に呼ばれるクロージャ
    func sendLog(event: PencilLogEvent, completion: @escaping (Bool) -> Void) {
        apiClient.send(event: event) { success in
            if success {
                completion(true)
            } else {
                // 失敗時はオフラインに保存
                self.offlineStore.save(event: event)
                completion(false)
            }
        }
    }
}
```

### 🔍 リーディング課題

1. `sendLog`関数にはいくつのパラメータがありますか？
2. `completion`パラメータの型は何ですか？これはクロージャですが、どのような引数を取り、何を返しますか？
3. `@escaping`というキーワードがついていますが、これはクロージャが関数の実行後も保持されることを示します。なぜこれが必要だと思いますか？
4. API送信が失敗した場合、どのような処理が行われますか？

---

## 演習問題 💪

[Exercise02_Functions.swift](./Exercise02_Functions.swift)を開いて、穴埋め問題に挑戦してください！

---

## 次のステップ

このレッスンを終えたら、[Lesson 03: 構造体とクラス](../03_Structs_and_Classes/)に進みましょう！
