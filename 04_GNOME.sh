#!/bin/bash

# 安装 Extension Manager，之后在图形界面里搜索安装扩展
sudo apt install -y gnome-shell-extension-manager

# 新窗口居中（大小仍由各应用自己决定）
gsettings set org.gnome.mutter center-new-windows true

# 在 Extension Manager 里安装以下扩展：
#   - AppIndicator and KStatusNotifierItem Support（托盘图标）
#   - Just Perfection（隐藏/调整 GNOME 界面元素）
#   - Blur my Shell（毛玻璃）
#   - Dash to Dock（可配置 dock；Ubuntu 自带 Ubuntu Dock 可先停用）
#   - Tiling Assistant（增强窗口平铺）
