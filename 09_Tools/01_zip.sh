#!/bin/bash
set -euo pipefail

# 对应 arch-notes/11_Tools/01_zip.sh（原装 p7zip）
# Ubuntu 26.04 已移除 p7zip-full，官方源改为 7zip（同样提供 7z 命令）
sudo apt install -y 7zip

7z --help | head -n 2 || true
