#!/bin/bash
set -euo pipefail

# 把 kitty 设为 Ubuntu 26.04 GNOME 的默认终端
# 需要先运行 00_kitty.sh 安装 kitty。
#
# Ubuntu 26.04 的 GNOME 默认终端由 xdg-terminal-exec 选择：
#   1. 在用户配置目录写 xdg-terminals.list（列出 kitty.desktop）
#   2. 将 x-terminal-emulator alternatives 指向 /usr/bin/kitty（兼容旧式调用）
#   3. 确认 GNOME 的 default-applications.terminal 使用 xdg-terminal-exec

if ! command -v kitty >/dev/null 2>&1; then
    echo "未找到 kitty，请先运行 00_kitty.sh 安装 kitty。" >&2
    exit 1
fi

config_home="${XDG_CONFIG_HOME:-$HOME/.config}"
mkdir -p "$config_home"

# 写入通用用户级终端优先级列表
printf 'kitty.desktop\n' > "$config_home/xdg-terminals.list"

# 如果存在更高优先级的桌面前缀覆盖文件（同目录下前缀文件先被解析），
# 也把第一项改成 kitty，避免旧配置继续优先选中 Ptyxis。
for f in "$config_home/ubuntu-xdg-terminals.list" "$config_home/gnome-xdg-terminals.list"; do
    if [ -f "$f" ]; then
        printf 'kitty.desktop\n' > "$f"
    fi
done

# GNOME 默认终端入口保持为 xdg-terminal-exec（由上面的列表决定具体终端）
gsettings set org.gnome.desktop.default-applications.terminal exec 'xdg-terminal-exec'
gsettings set org.gnome.desktop.default-applications.terminal exec-arg '--'

# 兼容仍调用 x-terminal-emulator 的程序
if command -v update-alternatives >/dev/null 2>&1 &&
   update-alternatives --list x-terminal-emulator 2>/dev/null | grep -qx '/usr/bin/kitty'; then
    sudo update-alternatives --set x-terminal-emulator /usr/bin/kitty
else
    echo "未找到 x-terminal-emulator 的 kitty 候选项，跳过 alternatives 设置。"
fi

# 验证 xdg-terminal-exec 当前选择的终端
selected_id=$(xdg-terminal-exec --print-id 2>/dev/null || true)
selected_cmd=$(xdg-terminal-exec --print-cmd 2>/dev/null | tr '\n' ' ' || true)
echo "xdg-terminal-exec 选择的终端: ${selected_id:-未知}"
echo "启动命令: ${selected_cmd:-未知}"

if [ "$selected_id" != "kitty.desktop" ]; then
    echo "警告：默认终端尚未切换到 kitty，请检查 $config_home 下的 *xdg-terminals.list。" >&2
    exit 1
fi

echo "kitty 已设为默认终端。若文件管理器等程序仍打开旧终端，注销重登一次即可。"
