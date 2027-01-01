#!/bin/bash
set -euo pipefail

# 对应 arch-notes/12_Terminal/98_install_dracula_theme.sh
# 原 Arch 脚本是给 KDE Konsole 下载 Dracula 配色文件。
# Ubuntu 26.04 默认终端是 Ptyxis，而 Ptyxis 已经内置 Dracula 调色板，
# 不需要下载/复制任何文件；在终端首选项里选择即可：
#   Ptyxis 菜单 → Preferences（首选项）→ Appearance（外观）→ Palette（调色板）→ Dracula
#
# 仅当系统另外安装了 Konsole 时，才按原脚本方式下载 Konsole 版 Dracula 配色。

if command -v ptyxis >/dev/null 2>&1; then
    if gresource list "$(command -v ptyxis)" 2>/dev/null | grep -qi '/palettes/dracula.palette'; then
        echo "Ptyxis 已内置 Dracula 调色板，无需下载。"
        echo "设置路径：Ptyxis 菜单 → 首选项 → 外观 → 调色板 → Dracula"
    else
        echo "当前 Ptyxis 未检测到内置 Dracula 调色板，可在首选项中导入自定义 .palette 文件。" >&2
    fi
fi

if command -v konsole >/dev/null 2>&1; then
    # 安装了 Konsole 时安装原版 Dracula Konsole 配色
    tmpdir=$(mktemp -d)
    trap 'rm -rf "$tmpdir"' EXIT

    curl -fsSL "https://github.com/dracula/konsole/archive/master.zip" -o "$tmpdir/dracula.zip"
    unzip -q "$tmpdir/dracula.zip" -d "$tmpdir"

    mkdir -p "$HOME/.local/share/konsole"
    cp "$tmpdir/konsole-master/Dracula.colorscheme" "$HOME/.local/share/konsole/"
    echo "已安装 Konsole 的 Dracula 配色到 ~/.local/share/konsole/Dracula.colorscheme"
else
    echo "未检测到 Konsole，跳过 Konsole 配色安装（Ubuntu 默认使用 Ptyxis）。"
fi
