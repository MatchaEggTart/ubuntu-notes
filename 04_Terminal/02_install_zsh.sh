#!/bin/bash
set -euo pipefail

# 对应 arch-notes/12_Terminal/01_install_zsh.sh
# 安装 zsh，并创建补全缓存目录
# Dotfiles 的 .zshrc 将 ZSH_COMPDUMP 指向 ~/.cache/zsh/compdump
sudo apt install -y zsh

mkdir -p "$HOME/.cache/zsh"

zsh --version
