# Lesson 05: オプショナル 🎁

このレッスンでは、Swiftの重要な概念であるオプショナル（Optional）について学びます。

## 📖 このレッスンで学ぶこと

- オプショナルとは何か
- オプショナルの宣言
- オプショナルバインディング（`if let`, `guard let`）
- オプショナルチェイニング
- nil合体演算子（`??`）

---

## オプショナルとは

オプショナルは「値があるかもしれないし、ないかもしれない」ことを表す型です。

### なぜ必要？

```swift
// 辞書から値を取得する例
let scores = ["Alice": 85, "Bob": 92]
let aliceScore = scores["Alice"]  // 値がある
let charlieScore = scores["Charlie"]  // 値がない（nil）
```

`scores["Charlie"]`のように、キーが存在しない場合は値がありません。この「値がない」状態を表すのが**nil**です。

---

## オプショナルの宣言

型の後ろに`?`をつけます。

```swift
var userName: String?  // String型 または nil
userName = "太郎"      // 値をセット
userName = nil         // nilに戻す
```

### 通常の型との違い

```swift
var normalString: String = "Hello"
// normalString = nil  // ❌ エラー！通常の型にnilは入れられない

var optionalString: String? = "Hello"
optionalString = nil   // ✅ OK！オプショナルはnilを許容
```

---

## オプショナルの中身を使う

オプショナルの値を使うには「アンラップ」が必要です。

### 方法1: if let（オプショナルバインディング）

```swift
let name: String? = "Swift"

if let unwrappedName = name {
    // nameに値がある場合のみ実行
    print("名前は\(unwrappedName)です")
} else {
    print("名前がありません")
}
```

### 方法2: guard let

早期リターンに便利です。

```swift
func greet(name: String?) {
    guard let unwrappedName = name else {
        print("名前がありません")
        return
    }
    // ここ以降、unwrappedNameは非オプショナルとして使える
    print("こんにちは、\(unwrappedName)さん！")
}
```

> 💡 **if let vs guard let**:
> - `if let`: 値がある場合に処理を行いたいとき
> - `guard let`: 値がない場合に早期リターンしたいとき

---

## オプショナルチェイニング

オプショナルなオブジェクトのプロパティやメソッドに安全にアクセスできます。

```swift
struct User {
    var name: String
    var email: String?
}

let user: User? = User(name: "太郎", email: "taro@example.com")

// オプショナルチェイニング
let emailLength = user?.email?.count  // Int? 型
```

`user`がnilなら、または`email`がnilなら、結果もnilになります。

---

## nil合体演算子（??）

オプショナルがnilの場合のデフォルト値を指定できます。

```swift
let userName: String? = nil
let displayName = userName ?? "ゲスト"
print(displayName)  // ゲスト
```

---

## 強制アンラップ（!）

「絶対にnilではない」と確信がある場合に使います。

```swift
let name: String? = "Swift"
print(name!)  // Swift
```

> ⚠️ **警告**: nilの場合にクラッシュするので、できるだけ避けましょう。

```swift
let name: String? = nil
print(name!)  // ❌ クラッシュ！
```

---

## コードリーディング 📖

以下は、SecHac4A-ArtProjectでよくあるオプショナルの使用パターンです。

```swift
class OfflineLogStore {
    /// 保存されているログを取得する
    /// - Returns: ログの配列、取得できなかった場合はnil
    func fetchLogs() -> [PencilLogEvent]? {
        // ファイルから読み込み...
        return nil  // 例
    }
    
    /// ログを送信キューに追加
    func queueForSending() {
        guard let logs = fetchLogs() else {
            print("送信するログがありません")
            return
        }
        
        // logsはここで [PencilLogEvent] 型として使える
        print("\(logs.count)件のログを送信します")
        
        for log in logs {
            // 各ログのメタデータを処理（オプショナルチェイニング）
            let priority = log.metadata?["priority"] ?? "normal"
            print("優先度: \(priority)")
        }
    }
}
```

### 🔍 リーディング課題

1. `fetchLogs()`の戻り値の型は何ですか？なぜオプショナルなのでしょう？
2. `guard let`を使っている理由は何ですか？`if let`に書き換えるとどうなりますか？
3. `log.metadata?["priority"]`で`?`が2つありますが、それぞれ何を意味していますか？
4. `?? "normal"`は何をしていますか？

---

## 演習問題 💪

[Exercise05_Optionals.swift](./Exercise05_Optionals.swift)を開いて、穴埋め問題に挑戦してください！

---

## 次のステップ

このレッスンを終えたら、[Lesson 06: SwiftUI基礎](../06_SwiftUI_Basics/)に進みましょう！
