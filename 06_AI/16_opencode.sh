#!/bin/bash

# 需要先运行 00_System/03_homebrew.sh
# 注意：anomalyco/tap/opencode 是 V1，opencode-v2 才是 V2
brew install anomalyco/tap/opencode-v2

opencode --version
