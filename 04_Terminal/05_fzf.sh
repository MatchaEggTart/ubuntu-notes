#!/bin/bash
set -euo pipefail

# 对应 arch-notes/12_Terminal/04_fzf.sh
sudo apt install -y fzf

fzf --version | head -n 1
