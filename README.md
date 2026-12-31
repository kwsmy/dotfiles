# dotfiles

chezmoi で管理する開発環境の設定

## インストール

> [!IMPORTANT]
> インストール前に、GitHub で `$USER` の値と同じ名前のブランチを作成する。

```sh
sh -c "$(curl -fsLS https://get.chezmoi.io/lb)" -- \
  init --apply --branch "$USER" \
  https://github.com/kwsmy/dotfiles.git
```
