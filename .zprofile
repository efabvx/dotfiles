# Homebrew（Apple Silicon と Intel）
for _brew in /opt/homebrew/bin/brew /usr/local/bin/brew; do
  [[ -x $_brew ]] && eval "$($_brew shellenv)" && break
done
unset _brew

# バージョン管理
# 起動を軽くするため、rbenv init などが設定する PATH と変数だけを書く（関数は .zshrc）。入っていない道具は飛ばす
[[ -d $HOME/.rbenv ]] && export PATH="$HOME/.rbenv/shims:$PATH"
if [[ -d $HOME/.pyenv ]]; then
  export PYENV_ROOT="$HOME/.pyenv"
  export PATH="$PYENV_ROOT/shims:$PATH"
fi

# Go
export GOPATH="$HOME/go"
if [[ -d $HOME/.goenv ]]; then
  export GOENV_ROOT="$HOME/.goenv"
  export PATH="$GOENV_ROOT/bin:$PATH:$GOENV_ROOT/shims"
  # 版は goenv global で選んだ物。.go-version があるフォルダでは goenv が切り替える
  if [[ -r $GOENV_ROOT/version ]]; then
    export GOROOT="$GOENV_ROOT/versions/$(<$GOENV_ROOT/version)"
    export GOPATH="$HOME/go/${GOROOT:t}"
  fi
fi
export GOBIN="$GOPATH/bin"
export PATH="$PATH:$GOBIN"
