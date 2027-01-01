#!/bin/bash
set -euo pipefail

# 安装 Ubuntu 为当前显卡推荐的 NVIDIA 驱动
# 本机 RTX 3070 Mobile 会安装 nvidia-driver-620-open：
#   - open 指内核模块开源；用户态驱动、CUDA 仍是 NVIDIA 闭源组件，AI 使用不受影响
#   - Ubuntu 26.04 混合显卡默认使用 on-demand 模式
#   - 安装完成后必须重启，重启前系统仍在使用 nouveau，nvidia-smi 会报错
sudo ubuntu-drivers install

# 查看当前显卡和推荐驱动（仅用于确认安装结果）
ubuntu-drivers devices | grep -B1 -A3 'NVIDIA' || true

# 隐藏 GNOME 设置 → Apps 中重复的 "NVIDIA X Server Settings"
# 原因：nvidia-settings 包同时提供应用启动器和 autostart 文件，两者名称、图标相同。
# 写入用户级 override 并设置 Hidden=true，不修改 /etc/xdg/autostart 下的系统文件。
# 禁用后登录时不再执行 nvidia-settings --load-config-only，不影响驱动和 CUDA。
mkdir -p "$HOME/.config/autostart"
cat > "$HOME/.config/autostart/nvidia-settings-autostart.desktop" <<'EOF'
[Desktop Entry]
Type=Application
Name=NVIDIA X Server Settings
Comment=Configure NVIDIA X Server Settings
Exec=/usr/bin/nvidia-settings --load-config-only
Terminal=false
Icon=nvidia-settings
Categories=Settings;
Hidden=true
X-GNOME-Autostart-enabled=false
EOF

# 校验生成的桌面条目格式（desktop-file-utils 通常已随桌面系统安装）
if command -v desktop-file-validate >/dev/null 2>&1; then
    desktop-file-validate "$HOME/.config/autostart/nvidia-settings-autostart.desktop"
fi

echo "NVIDIA 驱动已安装，请重启后生效；重复的 NVIDIA 自启动条目已隐藏。"
echo "重启后可用以下命令检查："
echo "  nvidia-smi"
echo "  prime-select query"
