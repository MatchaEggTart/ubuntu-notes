#!/bin/bash
set -euo pipefail

# 隐藏 GRUB 启动菜单中的 Memory test（memtest86+）条目
# 原理：Ubuntu 26.04 的 /etc/grub.d/20_memtest86+ 会读取 /etc/default/grub 中的
#       GRUB_DISABLE_MEMTEST，为 true 时直接退出，不再生成 memtest 启动项。
# 不卸载 memtest86+，也不修改 /etc/grub.d/20_memtest86+ 的权限或内容。
# 用法：./01_System/06_disable_grub_memtest.sh

if [ ! -f /etc/default/grub ]; then
    echo "未找到 /etc/default/grub。" >&2
    exit 1
fi

# 已有 GRUB_DISABLE_MEMTEST（含被注释掉的）则改为 true，否则追加到文件末尾
if grep -qE '^[[:space:]]*#?[[:space:]]*GRUB_DISABLE_MEMTEST=' /etc/default/grub; then
    sudo sed -i -E 's|^[[:space:]]*#?[[:space:]]*GRUB_DISABLE_MEMTEST=.*|GRUB_DISABLE_MEMTEST=true|' /etc/default/grub
else
    echo 'GRUB_DISABLE_MEMTEST=true' | sudo tee -a /etc/default/grub >/dev/null
fi

# 重新生成 GRUB 菜单
sudo update-grub

# 验证 grub.cfg 中不再包含真正的 memtest 菜单项
# 注意：grub.cfg 里始终会有 "### BEGIN /etc/grub.d/20_memtest86+ ###" 标记注释，
#       不能直接 grep memtest，否则会把注释误判成菜单项。
if sudo test -f /boot/grub/grub.cfg &&
   sudo grep -qiE '^[[:space:]]*menuentry[^#]*memtest' /boot/grub/grub.cfg; then
    echo "警告：/boot/grub/grub.cfg 中仍检测到 memtest 菜单项，请检查 /etc/default/grub。" >&2
    exit 1
fi

echo "已禁用 GRUB 的 Memory test 菜单项（memtest86+ 包保留，仅不再生成启动项）。"
