#!/bin/bash
set -euo pipefail

# 对应 arch-notes/12_Terminal/06_fzf-tab.sh
# fzf-tab：把 zsh 的 Tab 补全菜单换成 fzf 模糊搜索
# 需要先运行 03_install_ohmyzsh.sh；fzf 由 05_fzf.sh 安装。
#
# 原 Arch 脚本只克隆 fzf-tab，但 Dotfiles 的 .zshrc 插件列表是：
#   plugins=(git fzf zsh-autosuggestions fzf-tab zsh-syntax-highlighting)
# 所以这里同时安装 zsh-autosuggestions 和 zsh-syntax-highlighting 到
# ~/.oh-my-zsh/custom/plugins，避免 stow Dotfiles 后 oh-my-zsh 找不到插件。
# 插件顺序：fzf-tab 放在其他补全插件之后，zsh-syntax-highlighting 保持在最后。

if [ ! -d "$HOME/.oh-my-zsh" ]; then
    echo "请先运行 03_install_ohmyzsh.sh 安装 Oh My Zsh。" >&2
    exit 1
fi

plugins_dir="$HOME/.oh-my-zsh/custom/plugins"
mkdir -p "$plugins_dir"

clone_plugin() {
    local name="$1"
    local url="$2"
    if [ -d "$plugins_dir/$name/.git" ]; then
        echo "$name 已存在，跳过。"
    else
        git clone --depth=1 "$url" "$plugins_dir/$name"
    fi
}

clone_plugin fzf-tab https://github.com/Aloxaf/fzf-tab.git
clone_plugin zsh-autosuggestions https://github.com/zsh-users/zsh-autosuggestions.git
clone_plugin zsh-syntax-highlighting https://github.com/zsh-users/zsh-syntax-highlighting.git
