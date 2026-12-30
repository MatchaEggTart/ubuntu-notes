#!/bin/bash
set -euo pipefail

# 对应 arch-notes/11_Tools/97_cava.sh
sudo apt install -y cava

cava --version | head -n 1 || true
