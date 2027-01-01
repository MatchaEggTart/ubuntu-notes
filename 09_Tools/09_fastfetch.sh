#!/bin/bash
set -euo pipefail

# 对应 arch-notes/11_Tools/96_fastfetch.sh
# Ubuntu 26.04 源已包含 fastfetch 和 lolcat
sudo apt install -y fastfetch lolcat

fastfetch --version | head -n 1
