#!/bin/bash
set -euo pipefail

# 对应 arch-notes/11_Tools/05_nvim.sh
# Arch 包名 fd 在 Ubuntu 对应 fd-find，安装后的命令名为 fdfind
sudo apt install -y vim neovim wl-clipboard fd-find

# 创建 ~/.local/bin/fd 软链，让配置里习惯使用的 fd 命令可用
# （Ubuntu 的 .profile 会把 ~/.local/bin 加入 PATH，Dotfiles 的 .zshenv 也已包含）
mkdir -p "$HOME/.local/bin"
ln -sf "$(command -v fdfind)" "$HOME/.local/bin/fd"

nvim --version | head -n 1
"$HOME/.local/bin/fd" --version | head -n 1
