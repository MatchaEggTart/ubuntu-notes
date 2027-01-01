#!/bin/bash

# 安装 Extension Manager，之后在图形界面里搜索安装扩展
sudo apt install -y gnome-shell-extension-manager

# 新窗口居中（大小仍由各应用自己决定）
gsettings set org.gnome.mutter center-new-windows true

# Alt+Tab 逐个切换所有工作区的窗口，Super+Tab 按应用分组切换（同样跨所有工作区）
# Ubuntu 26.04 默认 window switcher 只切当前工作区，这里把两个切换器都设为跨所有工作区
gsettings set org.gnome.desktop.wm.keybindings switch-windows "['<Alt>Tab']"
gsettings set org.gnome.desktop.wm.keybindings switch-windows-backward "['<Shift><Alt>Tab']"
gsettings set org.gnome.desktop.wm.keybindings switch-applications "['<Super>Tab']"
gsettings set org.gnome.desktop.wm.keybindings switch-applications-backward "['<Shift><Super>Tab']"
gsettings set org.gnome.shell.app-switcher current-workspace-only false
gsettings set org.gnome.shell.window-switcher current-workspace-only false

# Ubuntu 26.04 的 gnome-shell-ubuntu-extensions 已自带：
#   - Ubuntu Dock（Dash to Dock 的 Ubuntu 分支）
#   - AppIndicator（托盘图标）
#   - Tiling Assistant（窗口平铺）
#   - Desktop Icons NG
# 所以只需在 Extension Manager 里额外安装：
#   - Just Perfection（隐藏/调整 GNOME 界面元素）
#   - Blur my Shell（毛玻璃）
# 不要再装独立版 Dash to Dock，会和 Ubuntu Dock 冲突
# Dock 可在「设置 → Ubuntu Desktop → Dock」调整，或用 gsettings：
#   gsettings set org.gnome.shell.extensions.dash-to-dock dock-position BOTTOM
#   gsettings set org.gnome.shell.extensions.dash-to-dock extend-height false
#   gsettings set org.gnome.shell.extensions.dash-to-dock click-action 'minimize'
