# dotfiles

macOS 向け個人設定ファイル群。

`install.sh` で Homebrew・パッケージのインストールとシンボリックリンクの作成まで完結する。

## 管理対象

| ファイル | 用途 |
|---|---|
| `.zshrc` | Zsh 設定 |
| `.zprofile` | PATH とバージョン管理の設定 |
| `.gitconfig` | Git 設定（メールアドレスは `~/.gitconfig.local`） |
| `.config/git/ignore` | 全リポジトリ共通の gitignore |
| `.config/mise/config.toml` | mise 設定（Node.js の版） |
| `.vimrc` | Vim 設定 |
| `.wezterm.lua` | WezTerm 設定（日本語入力対応含む） |
| `.vscode/settings.json` | VS Code 設定 |
| `.vscode/keybindings.json` | VS Code のキー割り当て |
| `.claude/settings.json` | Claude Code 設定 |
| `Brewfile` | Homebrew で入れるコマンド・アプリ・VS Code の拡張 |
| `macos.sh` | Dock・Finder・キーボードなど Mac 本体の設定 |

## インストール

```sh
git clone <this-repo> ~/dotfiles
cd ~/dotfiles
bash install.sh
```

インストール内容:
- **Homebrew** （未導入なら自動インストール）
- `Brewfile` に書いたコマンド・アプリ・VS Code の拡張
- 各設定ファイルのシンボリックリンク（既存ファイルは `.bak` でバックアップ）

完了後は `source ~/.zshrc` を実行し、WezTerm / VS Code を再起動する。

Mac 本体の設定は別に実行する。

```sh
bash macos.sh
```

## リポジトリに入れない設定

このリポジトリは公開している。次の物はホームの別のファイルに書き、Git で管理しない。

| ファイル | 書く物 |
|---|---|
| `~/.zshrc.local` | トークンなどの秘密の値、仕事用の alias、Mac ごとに違う設定 |
| `~/.gitconfig.local` | `[user]` の `email`、仕事用の設定 |
