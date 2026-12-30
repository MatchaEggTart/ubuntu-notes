#!/bin/bash
set -euo pipefail

# 天选3（ASUS TUF Gaming F15 FX507ZR）安装 asusctl + ROG Control Center
# 项目：OpenGamingCollective/asusctl
# Ubuntu 26.04 通过 ublue-os Homebrew tap 安装，系统内核 7.0 已自带 asus-armoury。
# 功能：电池充电上限、风扇曲线、性能模式、GPU MUX、键盘背光等。
# 用法：./04_Hardware/14_ASUS_Control.sh [电池充电上限 20-100，默认 60]
LIMIT="${1:-60}"

if ! [[ "$LIMIT" =~ ^[0-9]+$ ]] || [ "$LIMIT" -lt 20 ] || [ "$LIMIT" -gt 100 ]; then
    echo "用法: $0 [20-100，默认 60]" >&2
    exit 1
fi

# Homebrew 由 00_System/03_homebrew.sh 安装
if ! command -v brew >/dev/null 2>&1; then
    echo "未找到 brew，请先运行 00_System/03_homebrew.sh。" >&2
    exit 1
fi

# 支持通过 SUDO_ASKPASS 弹出图形密码框（例如从非交互 shell 运行）
if [ -n "${SUDO_ASKPASS:-}" ]; then
    SUDO=(sudo -A)
else
    SUDO=(sudo)
fi

# 添加 ublue-os tap（已添加则跳过；Homebrew 会把 homebrew-tap 简写为 ublue-os/tap）
if ! brew tap | grep -qx 'ublue-os/tap'; then
    brew tap ublue-os/homebrew-tap
fi

# Homebrew 7 默认拒绝加载未受信任的第三方 tap cask，需要显式信任。
# 只信任本次用到的两个 cask，不信任整个 tap。
brew trust --cask ublue-os/tap/asusctl-linux
brew trust --cask ublue-os/tap/rog-control-center-linux

# asusctl cask 安装：
#   - asusd / asus-shutdown 系统服务（/etc/systemd/system）
#   - udev 规则 /etc/udev/rules.d/99-asusd.rules
#   - D-Bus 配置 /etc/dbus-1/system.d/asusd.conf
#   - 守护进程文件 /opt/ublue-asusctl
# rog-control-center cask 安装图形界面到用户目录并创建桌面启动器。
# 安装过程中 cask 需要 sudo 权限。
brew install --cask asusctl-linux
brew install --cask rog-control-center-linux

# asusd 和 power-profiles-daemon 都会写 platform_profile / CPU EPP，同时运行会冲突。
# 这里让 asusd 统一管理性能模式，因此停用并 mask PPD，防止被 D-Bus 再次激活。
# 想改回由 GNOME 管理性能模式时：
#   sudo systemctl unmask power-profiles-daemon.service
#   sudo systemctl enable --now power-profiles-daemon.service
# 然后让 asusd 不再管理 profile（见 /etc/asusd/asusd.ron）。
# 注意不要启用 asusd-user.service：上游已弃用且当前版本启动会崩溃。
"${SUDO[@]}" bash -c '
    set -e
    systemctl mask --now power-profiles-daemon.service
    systemctl enable --now asusd.service asus-shutdown.service
    udevadm control --reload
    udevadm trigger
    udevadm settle --timeout=5 || true
'

# 刷新用户级桌面启动器和图标缓存
gtk-update-icon-cache "$HOME/.local/share/icons/hicolor" -f -t >/dev/null 2>&1 || true
update-desktop-database "$HOME/.local/share/applications" >/dev/null 2>&1 || true

# 等待 asusd 的 D-Bus 接口就绪，然后设置电池充电上限
ready=0
for _ in $(seq 1 15); do
    if asusctl battery info >/dev/null 2>&1; then
        ready=1
        break
    fi
    sleep 1
done

if [ "$ready" -ne 1 ]; then
    echo "asusd 未就绪，请检查：sudo journalctl -b -u asusd" >&2
    exit 1
fi

asusctl battery limit "$LIMIT"

# 输出硬件支持情况和当前电池上限，确认安装结果
asusctl battery info
asusctl info --show-supported || true
