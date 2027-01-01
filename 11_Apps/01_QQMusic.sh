#!/bin/bash
set -euo pipefail

# 安装 QQMusic（已安装则跳过）；默认使用 Downloads 里的安装包
# 用法: ./11_Apps/01_QQMusic.sh [qqmusic_*.deb 路径]
deb="${1:-$HOME/Downloads/qqmusic_1.1.8_amd64.deb}"

if ! dpkg -s qqmusic >/dev/null 2>&1; then
    if [ ! -f "$deb" ]; then
        echo "找不到安装包: $deb" >&2
        exit 1
    fi
    sudo apt install -y "$deb"
fi

# Ubuntu 26.04 上 QQMusic 1.1.8 的 GPU 进程会被 seccomp 以 SIGSYS 杀死，
# 报错 "The display compositor is frequently crashing. Goodbye." 后闪退。
# 只关闭 GPU 进程沙箱即可启动（--disable-gpu 无效，仍会崩）。
# 用用户级桌面启动项覆盖 /usr/share/applications/qqmusic.desktop，避免更新包时被覆盖。
mkdir -p "$HOME/.local/share/applications"
cat > "$HOME/.local/share/applications/qqmusic.desktop" <<'EOF'
[Desktop Entry]
Name=qqmusic
Exec=/opt/qqmusic/qqmusic --disable-gpu-sandbox %U
Terminal=false
Type=Application
Icon=qqmusic
StartupWMClass=qqmusic
Comment=Tencent QQMusic
Categories=AudioVideo;
EOF
update-desktop-database "$HOME/.local/share/applications" 2>/dev/null || true

# 终端直接运行 qqmusic 也自动带参数（/usr/local/bin 优先于 /usr/bin/qqmusic）
sudo tee /usr/local/bin/qqmusic >/dev/null <<'EOF'
#!/bin/sh
exec /opt/qqmusic/qqmusic --disable-gpu-sandbox "$@"
EOF
sudo chmod +x /usr/local/bin/qqmusic
