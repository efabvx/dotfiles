#!/bin/bash
# macos.sh — Mac 本体の設定を入れるスクリプト。何度実行しても同じ結果になる
# 使い方: bash macos.sh

set -euo pipefail

# Dock: 自動で隠す、アイコンを小さくする
defaults write com.apple.dock autohide -bool true
defaults write com.apple.dock tilesize -int 30

# Finder: 下にパスと状態を出す、リスト表示にする
defaults write com.apple.finder ShowPathbar -bool true
defaults write com.apple.finder ShowStatusBar -bool true
defaults write com.apple.finder FXPreferredViewStyle -string Nlsv

# キーボード: 押し続けたときの反復を速くする、英字のスペルを自動で直さない
defaults write NSGlobalDomain KeyRepeat -int 2
defaults write NSGlobalDomain InitialKeyRepeat -int 15
defaults write NSGlobalDomain NSAutomaticSpellingCorrectionEnabled -bool false

# スクロールの向き: ナチュラルにしない
defaults write NSGlobalDomain com.apple.swipescrolldirection -bool false

# スクリーンショットの保存先
mkdir -p "$HOME/screenshots"
defaults write com.apple.screencapture location -string "$HOME/screenshots"

killall Dock Finder SystemUIServer 2>/dev/null || true
echo "Mac の設定を入れました。キーボードとスクロールの設定は、ログインし直すと反映されます。"
