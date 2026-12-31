---
name: import-dotfiles
description: 配置先で追加・編集した dotfiles を chezmoi の管理元に取り込む。
---

# dotfiles の取り込み

## 手順

1. 指定された配置先のパスを `$target` とし、指定がなければ、変更一覧から対象を選んでもらうか、パスを入力してもらう。

   ```bash
   chezmoi status --include files
   ```

2. `source-path` の結果に応じて波括弧内の `add`（未管理ファイル）、`re-add`（管理済みの通常ファイル）、`edit`（テンプレート）から1つを選び、テンプレートは変数や条件分岐を保って差分を反映する。

   ```bash
   chezmoi source-path "$target"
   chezmoi {add, re-add, edit} "$target"
   ```

3. 取り込み後に差分がないことを確認し、取り込んだファイルを報告する。

   ```bash
   chezmoi diff "$target"
   ```
