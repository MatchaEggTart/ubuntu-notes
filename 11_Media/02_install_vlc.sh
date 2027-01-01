#!/bin/bash
set -euo pipefail

# 对应 arch-notes/13_Media/02_install_vlc.sh（Ubuntu 版）
# Arch 安装的是 vlc + vlc-plugin-ffmpeg；
# Ubuntu 的 vlc 包已通过依赖包含 FFmpeg 解码插件，没有单独的 vlc-plugin-ffmpeg 包。
sudo apt install -y vlc

vlc --version | head -n 1
