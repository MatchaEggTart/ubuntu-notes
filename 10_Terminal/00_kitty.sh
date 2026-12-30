#!/bin/bash
set -euo pipefail

# 安装 kitty 终端（Ubuntu 26.04 官方源提供 0.45）
# 配置、主题由 Dotfiles 的 config/kitty 统一管理，本脚本只安装软件。
# 字体 Maple Mono NF CN 由 02_Fonts/09_maple-mono.sh 安装。
# 如果 GNOME Wayland + IBus/Rime 下中文输入法候选框无法触发，
# 可以在环境中加入 GLFW_IM_MODULE=ibus 再启动 kitty。
sudo apt install -y kitty

kitty --version
