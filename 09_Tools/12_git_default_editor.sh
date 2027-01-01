#!/bin/bash
set -euo pipefail

# 对应 arch-notes/11_Tools/git_default_editor.sh
# 将 git 默认编辑器设置为 emacs（需先安装 04_emacs.sh）
git config --global core.editor emacs

git config --global --get core.editor
