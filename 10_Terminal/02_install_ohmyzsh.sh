#!/bin/bash
set -euo pipefail

# 对应 arch-notes/12_Terminal/02_install_ohmyzsh.sh
# 需要先运行 01_install_zsh.sh
# 注意：Oh My Zsh 安装脚本是交互式的，会询问是否把 zsh 设为默认 shell，
#       并备份/替换当前 ~/.zshrc；之后由 Dotfiles 的 01_run_stow.sh 接管 ~/.zshrc。
if ! command -v zsh >/dev/null 2>&1; then
    echo "请先运行 01_install_zsh.sh 安装 zsh。" >&2
    exit 1
fi

if [ -d "$HOME/.oh-my-zsh" ]; then
    echo "~/.oh-my-zsh 已存在，跳过安装。"
    exit 0
fi

# 按原 Arch 脚本方式：克隆到 Downloads 再运行官方安装脚本
mkdir -p "$HOME/Downloads"
if [ ! -d "$HOME/Downloads/ohmyzsh" ]; then
    git clone --depth=1 https://github.com/ohmyzsh/ohmyzsh.git "$HOME/Downloads/ohmyzsh"
fi

sh "$HOME/Downloads/ohmyzsh/tools/install.sh"
