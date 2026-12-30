# zsh-abbr の略語（Space か Enter で展開され、履歴には展開後のコマンドが残る）
#
# 文法: 道具 + 動作 + 修飾（例: g + b + d → git branch --delete）
# - git は Oh My Zsh の git プラグインに合わせる。独自の略語は gcA だけ
# - 小文字は通常の操作、大文字は同じ操作の強制・書き換え版（gbd → gbD）
# - reset --hard と素の push --force は、誤爆を避けるため登録しない
# - gcp（cherry-pick）は coreutils の gcp と衝突するため登録しない
# - d は docker 用に空けておく（dc は既存コマンドなので、compose は dco にする）
#
# -S（セッション限定）で登録する。付けないと zsh-abbr が別ファイルに保存し、
# 追加のたびに書き直すため、コメントが消えてしまう。

# git
abbr -S -qq g='git'

abbr -S -qq gst='git status'
abbr -S -qq gsb='git status --short --branch'

abbr -S -qq gd='git diff'
abbr -S -qq gds='git diff --staged'
abbr -S -qq gsh='git show'

abbr -S -qq ga='git add'
abbr -S -qq gaa='git add --all'
abbr -S -qq gapa='git add --patch'

abbr -S -qq gc='git commit --verbose'
abbr -S -qq gcA='git commit --verbose --amend'

abbr -S -qq glo='git log --oneline --decorate'
abbr -S -qq glog='git log --oneline --decorate --graph'
abbr -S -qq gloga='git log --oneline --decorate --graph --all'

abbr -S -qq gb='git branch'
abbr -S -qq gba='git branch --all'
abbr -S -qq gbd='git branch --delete'
abbr -S -qq gbD='git branch --delete --force'

abbr -S -qq gsw='git switch'
abbr -S -qq gswc='git switch --create'
abbr -S -qq grs='git restore'
abbr -S -qq grst='git restore --staged'

abbr -S -qq gf='git fetch'
abbr -S -qq gl='git pull'
abbr -S -qq gp='git push'
abbr -S -qq gpf='git push --force-with-lease --force-if-includes'

abbr -S -qq gsta='git stash push'
abbr -S -qq gstp='git stash pop'
abbr -S -qq gstl='git stash list'

abbr -S -qq grv='git remote --verbose'
abbr -S -qq gwt='git worktree'

# chezmoi（a は git と揃えて add。ホームを上書きする apply は ap と長くする）
abbr -S -qq cz='chezmoi'
abbr -S -qq cza='chezmoi add'
abbr -S -qq czr='chezmoi re-add'
abbr -S -qq czap='chezmoi apply'
abbr -S -qq czd='chezmoi diff'
abbr -S -qq czs='chezmoi status'
abbr -S -qq cze='chezmoi edit'
abbr -S -qq czm='chezmoi managed'
abbr -S -qq czg='chezmoi git --'
abbr -S -qq czcd='chezmoi cd'

# uv
abbr -S -qq uvr='uv run'
abbr -S -qq uvp='uv run python'

# Claude Code
abbr -S -qq c='claude'
