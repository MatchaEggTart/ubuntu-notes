#!/bin/bash
set -euo pipefail

# 在无图形界面的 Ubuntu（Server / minimal / Ubuntu Live 安装后无桌面）补装 GNOME 桌面
# 用法：
#   ./01_System/02_install_ubuntu_desktop.sh            # 默认完整版：ubuntu-desktop
#   ./01_System/02_install_ubuntu_desktop.sh minimal    # 精简版：ubuntu-desktop-minimal
#
# 说明：
#   - 如果目标桌面元包已经安装（例如 Ubuntu Live Desktop 安装的系统），会自动跳过，不重复安装。
#   - ubuntu-desktop / ubuntu-desktop-minimal 的 Recommends 里包含 snapd，
#     安装前必须先执行 01_un_snap.sh 写入 nosnap.pref（Pin-Priority: -10），
#     否则 apt 可能把 snapd 以及 snap 版 Firefox 一起装回来。
#   - 新安装桌面后需要重启，进入 GDM 图形登录界面。

dir=$(cd "$(dirname "$0")" && pwd -P)
mode="${1:-full}"

case "$mode" in
    full)
        pkg="ubuntu-desktop"
        ;;
    minimal)
        pkg="ubuntu-desktop-minimal"
        ;;
    *)
        echo "用法: $0 [full|minimal]" >&2
        exit 1
        ;;
esac

if dpkg -s "$pkg" >/dev/null 2>&1; then
    echo "$pkg 已安装，跳过桌面安装。"
else
    # 检查 snapd 是否已经被禁止安装；没有的话先执行 01_un_snap.sh
    if [ ! -f /etc/apt/preferences.d/nosnap.pref ] ||
       ! grep -q '^Pin-Priority: -10' /etc/apt/preferences.d/nosnap.pref; then
        echo "未检测到 snapd 禁止规则，先执行 01_un_snap.sh ..."
        bash "$dir/01_un_snap.sh"
    fi

    sudo apt update
    sudo DEBIAN_FRONTEND=noninteractive apt install -y "$pkg"

    # 检查 snapd 没有被作为推荐依赖带回来
    if dpkg -s snapd >/dev/null 2>&1; then
        echo "警告：snapd 被装回来了，请检查 /etc/apt/preferences.d/nosnap.pref 并重新运行 01_un_snap.sh。" >&2
        exit 1
    fi

    echo "已安装 $pkg，请重启进入图形登录界面：sudo reboot"
fi

# 确保系统默认启动到图形界面并启用 GDM
sudo systemctl set-default graphical.target
sudo systemctl enable gdm3
