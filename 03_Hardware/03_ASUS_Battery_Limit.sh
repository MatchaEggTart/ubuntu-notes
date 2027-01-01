#!/bin/bash
set -euo pipefail

# 天选3（ASUS TUF Gaming F15 FX507ZR）设置电池充电上限
# 备选方案：与 02_ASUS_Control.sh（asusctl）二选一，不要同时使用。
# Windows 下 MyASUS 的设置不会同步到 Linux；内核 asus-wmi 提供
# /sys/class/power_supply/BAT*/charge_control_end_threshold 接口。
# 用法: ./08_Hardware/03_ASUS_Battery_Limit.sh [20-100，默认 60]
LIMIT="${1:-60}"

if ! [[ "$LIMIT" =~ ^[0-9]+$ ]] || [ "$LIMIT" -lt 20 ] || [ "$LIMIT" -gt 100 ]; then
    echo "用法: $0 [20-100，默认 60]" >&2
    exit 1
fi

# 允许直接用 root 运行（如 pkexec），普通用户运行时自动加 sudo
if [ "$(id -u)" -eq 0 ]; then
    SUDO=()
else
    SUDO=(sudo)
fi

# 找到支持充电上限设置的电池（本机为 BAT1）
bat=""
for p in /sys/class/power_supply/BAT*; do
    if [ -e "$p/charge_control_end_threshold" ]; then
        bat="$p"
        break
    fi
done
if [ -z "$bat" ]; then
    echo "未找到 charge_control_end_threshold 接口。" >&2
    exit 1
fi

# 写入 udev 规则：开机时内核注册电池设备后自动设置上限，重启后继续生效
rule="/etc/udev/rules.d/60-asus-battery-charge-limit.rules"
"${SUDO[@]}" tee "$rule" >/dev/null <<EOF
# ASUS 电池充电上限（由 03_ASUS_Battery_Limit.sh 生成）
ACTION=="add", SUBSYSTEM=="power_supply", KERNEL=="BAT*", ATTR{charge_control_end_threshold}=="*", ATTR{charge_control_end_threshold}="$LIMIT"
EOF

# 立即应用当前值，并让 udev 加载规则、模拟开机 add 事件
echo "$LIMIT" | "${SUDO[@]}" tee "$bat/charge_control_end_threshold" >/dev/null
"${SUDO[@]}" udevadm control --reload-rules
"${SUDO[@]}" udevadm trigger --action=add --subsystem-match=power_supply
"${SUDO[@]}" udevadm settle --timeout=5 || true

# 验证当前阈值
current="$(cat "$bat/charge_control_end_threshold")"
echo "当前充电上限: ${current}% ($bat/charge_control_end_threshold)"
if [ "$current" != "$LIMIT" ]; then
    echo "警告：写入后的值与目标 ${LIMIT}% 不一致，请检查 udev 规则。" >&2
    exit 1
fi
