# robos1

# textst

標準入力からテキストを読み込み、行数単・語数・文字数をカウントするLinuxコマンドです。

## 機能

`textst` は標準入力から受け取ったテキストについて、次の3つを計算します。

- 行数
- 単語数
- 文字数

結果は `行数 単語数 文字数` の順番で標準出力に出力します。

## 使用方法

### 実行方法

```bash
./textst
```

標準入力からテキストを入力し、終了するときは `Ctrl + D` を押します。

### パイプを使った実行例

```bash
printf "Hello World" | ./textst
```

出力：

```text
1 2 11
```

複数行の場合：

```bash
printf "Hello\nWorld\nPython\n" | ./textst
```

出力：

```text
3 3 19
```

日本語の場合：

```bash
printf "こんにちは 世界" | ./textst
```

出力：

```text
1 2 8
```

## 動作環境

- Linux
- Python 3

## テスト

テストスクリプトを実行することで、複数の入力パターンに対する動作を確認できます。

```bash
./test.bash
```

GitHub Actionsによる自動テストにも対応しています。

## ライセンス

BSD 3-Clause License


このソフトウェアパッケージは、3条項BSDライセンスの下、再頒布および使用が許可されます。
- © 2026 Haruki Korai
詳細は LICENSE を参照してください。
