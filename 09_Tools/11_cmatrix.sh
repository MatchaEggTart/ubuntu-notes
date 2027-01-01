#!/bin/bash
set -euo pipefail

# 对应 arch-notes/11_Tools/98_cmatrix.sh（Arch 用 AUR 的 cmatrix-git）
# Ubuntu 官方源有 cmatrix 稳定版，功能相同，直接 apt 安装
sudo apt install -y cmatrix

cmatrix -V | head -n 1 || true
