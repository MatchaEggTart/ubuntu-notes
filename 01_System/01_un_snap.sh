# 禁止 apt 安装/拉回 snapd（放在最前面，之后 apt install ubuntu-desktop 不会带入 snapd）
sudo tee /etc/apt/preferences.d/nosnap.pref >/dev/null <<'EOF'
Package: snapd
Pin: release a=*
Pin-Priority: -10
EOF

# 卸载所有 snap 安装的软件（先卸用户应用，再卸 base）
snap list 2>/dev/null | awk 'NR>1 && $1!="snapd" {print $1}' | xargs -r sudo snap remove --purge
snap list 2>/dev/null | awk 'NR>1 {print $1}' | xargs -r sudo snap remove --purge

# 卸载 snapd 及其插件
sudo apt purge -y snapd
sudo apt purge -y gnome-software-plugin-snap

# 禁止 apt 重新自动安装 snapd
sudo apt-mark hold snapd

# 清理 snap 残留
sudo rm -rf /var/cache/snapd /var/lib/snapd /snap /var/snap ~/snap

sudo apt update
