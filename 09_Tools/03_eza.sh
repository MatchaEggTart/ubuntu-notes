#!/bin/bash
set -euo pipefail

# 对应 arch-notes/11_Tools/03_eza.sh
# 安装 eza（ls 的现代替代品）；Dotfiles 的 .zshrc 里已有 eza/ezal 等别名
sudo apt install -y eza

eza --version | head -n 1
