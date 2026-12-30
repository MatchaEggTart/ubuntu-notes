#!/bin/bash
set -euo pipefail

# 对应 arch-notes/12_Terminal/05_zoxide.sh
# 安装 zoxide（z / zi 快速目录跳转）
# Dotfiles 的 .zshrc 已包含：eval "$(zoxide init zsh)"
# 本脚本不修改 shell 配置，统一由 Dotfiles 管理。
sudo apt install -y zoxide

zoxide --version
