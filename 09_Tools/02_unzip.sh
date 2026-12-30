#!/bin/bash
set -euo pipefail

# 对应 arch-notes/11_Tools/02_unzip.sh
sudo apt install -y unzip

unzip -v | head -n 1
