#!/bin/bash
set -euo pipefail

# 对应 arch-notes/12_Terminal/99_install_powerlevel10k.sh
# 需要先运行 02_install_ohmyzsh.sh
# 说明：Dotfiles 的 .zshrc 当前默认使用 oh-my-posh（p10k 配置行是注释状态），
#       这里仍按 Arch 脚本安装 p10k 主题，方便以后切换。

if [ ! -d "$HOME/.oh-my-zsh" ]; then
    echo "请先运行 02_install_ohmyzsh.sh 安装 Oh My Zsh。" >&2
    exit 1
fi

zsh_custom="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"
target="$zsh_custom/themes/powerlevel10k"

if [ -d "$target/.git" ]; then
    echo "powerlevel10k 已存在，跳过。"
else
    mkdir -p "$zsh_custom/themes"
    git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "$target"
fi
