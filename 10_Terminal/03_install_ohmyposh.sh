#!/bin/bash
set -euo pipefail

# 对应 arch-notes/12_Terminal/03_install_ohmyposh.sh
# Arch 用 paru 安装 oh-my-posh；Ubuntu 官方源没有该包，使用 Homebrew 安装
# （需先运行 00_System/03_homebrew.sh）
if ! command -v brew >/dev/null 2>&1; then
    echo "未找到 brew，请先运行 00_System/03_homebrew.sh。" >&2
    exit 1
fi

brew install oh-my-posh

# Dotfiles 的 .zshenv 把 ~/.local/bin 加入 PATH，但不包含 Homebrew 目录；
# 创建软链，保证 stow Dotfiles 后 zsh 里也能直接调用 oh-my-posh。
mkdir -p "$HOME/.local/bin"
ln -sf "$(brew --prefix)/bin/oh-my-posh" "$HOME/.local/bin/oh-my-posh"

"$HOME/.local/bin/oh-my-posh" --version | head -n 1
