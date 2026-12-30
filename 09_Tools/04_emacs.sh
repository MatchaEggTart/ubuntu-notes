#!/bin/bash
set -euo pipefail

# 对应 arch-notes/11_Tools/04_emacs.sh
# Ubuntu 源提供 Emacs 30.2，emacs 元包会安装带 GUI 的版本
sudo apt install -y emacs

emacs --version | head -n 1
