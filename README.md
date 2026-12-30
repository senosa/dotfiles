# dotfiles

macOS の設定を [chezmoi](https://www.chezmoi.io/) で管理。構成と日常の操作は [CLAUDE.md](CLAUDE.md) を参照。

## 新しい Mac での復元手順

手順 1〜3 は、最初に開いたターミナルのまま続けて実行する。途中で新しいシェルを開くと、必要なツールがまだなく `.zshrc` がエラーになる。

### 1. Homebrew を入れる

```sh
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
eval "$(/opt/homebrew/bin/brew shellenv)"
```

### 2. dotfiles を反映する

SSH 鍵はまだ使えないので、HTTPS で取得する。

```sh
brew install chezmoi
chezmoi init --apply senosa/dotfiles
```

### 3. ツールとアプリを入れる

App Store 以外のアプリもここで入る。`XDG_CONFIG_HOME` は、Brewfile の読み込み先と tap の信頼設定の保存先を `~/.config/homebrew/` にするために必要。

```sh
export XDG_CONFIG_HOME="$HOME/.config"
brew bundle --global
```

途中で失敗したら、原因を直して同じコマンドを再実行する。終わったらターミナルを閉じ、以降は Ghostty で行う。

### 4. 1Password と GitHub をつなぐ

1. 1Password にサインインする（Emergency Kit を使う）
2. 1Password の設定 → 開発者 で SSH エージェントを有効にする
3. 接続を確認する。1Password の承認ダイアログが出て、`Hi senosa!` と返れば成功

   ```sh
   ssh -T git@github.com
   ```

4. `gh` にログインする。接続方式は **SSH** を選び、SSH 鍵の新規作成やアップロードはしない

   ```sh
   gh auth login
   ```

5. dotfiles のリモートを SSH に切り替える

   ```sh
   chezmoi git -- remote set-url origin git@github.com:senosa/dotfiles.git
   ```

### 5. 言語とプラグインを入れる

```sh
mise install     # Node / Python
ya pkg install   # yazi のプラグインとテーマ
nvim             # 初回起動でプラグインが入る
```

zsh のプラグインは、シェルの起動時に sheldon が入れる。

### 6. Claude Code と Codex のコマンド版を準備する

デスクトップアプリの Claude と ChatGPT、コマンド版の Codex（`codex`）は手順 3 で導入済み。ここではコマンド版の Claude Code（`claude`）だけを入れる。自動更新されるように、Homebrew ではなく公式インストーラを使う。

```sh
curl -fsSL https://claude.ai/install.sh | bash
```

Codex の `~/.codex/config.toml` はアプリが書き換えるため管理していない。次の設定を手で加える。最初の 3 行はファイルの先頭（`[...]` の行より前）に書く。

```toml
approval_policy = "on-request"
approvals_reviewer = "auto_review"
default_permissions = "workspace-net"

[permissions.workspace-net]
description = "標準のワークスペース権限にネット接続だけを足す"
extends = ":workspace"

[permissions.workspace-net.network]
enabled = true
```

### 7. Homebrew で入れないアプリを入れる

| 入手元 | アプリ | 補足 |
|---|---|---|
| App Store | Spark Desktop | 表示名は「Spark Mail - AI搭載メールアプリ」。旧版の「Spark - メールアプリ by Readdle」ではない |
| App Store | Pixea, AdGuard Mini | AdGuard Mini の表示名は「AdGuard: Ad Blocker for Safari」 |
| App Store | Keynote, Numbers, Pages | 必要になったら |
| [公式サイト](https://folivora.ai/) | BetterTouchTool | Homebrew で更新すると macOS の権限が無効になることがある |
| [公式サイト](https://eagle.cool/) | Eagle | 画像管理。Homebrew の `eagle` は Autodesk の別アプリ |
| 自前ビルド | cooViewer | [plife18/cooViewer](https://github.com/plife18/cooViewer) を[この記事](https://plife.techwp.net/2022/09/19/build-apple-silicon-ed-cooviewer-2/)の手順でビルド |

App Store のアプリは `mas` でも入れられる（App Store にサインインしておく）。

```sh
mas install 6445813049 1507782672 1440147259   # Spark Desktop, Pixea, AdGuard Mini
```

### 8. 仕上げ

- Karabiner-Elements、BetterTouchTool、Raycast、Shottr などに、求められた権限をシステム設定で許可する
- IINA の設定 → キー割り当て で `my` を選ぶ
- IINA の設定 → プラグイン で Directory Navigator と Now Playing を有効にする
- 設定のずれがないか確認する（何も表示されなければよい）

  ```sh
  chezmoi status
  ```
