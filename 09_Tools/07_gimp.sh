#!/bin/bash
set -euo pipefail

# 对应 arch-notes/11_Tools/07_gimp.sh
# Ubuntu 26.04 源提供 GIMP 3.2
sudo apt install -y gimp

gimp --version | head -n 1
