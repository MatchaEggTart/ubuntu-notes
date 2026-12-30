#!/bin/bash
set -euo pipefail

# 对应 arch-notes/11_Tools/08_obs.sh
# Arch 的桌面是 KDE，所以安装 xdg-desktop-portal-kde；
# Ubuntu 是 GNOME，使用 xdg-desktop-portal-gnome 即可
sudo apt install -y obs-studio xdg-desktop-portal xdg-desktop-portal-gnome

# 录制目录（与 Arch 脚本保持一致）
mkdir -p "$HOME/Videos/Record"

# 可选：obs-cmd 为第三方工具，不在本脚本安装范围内
# 备注：OBS WebSocket 默认端口 4455，可在 OBS 设置中开启
