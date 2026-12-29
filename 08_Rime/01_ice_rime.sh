#!/bin/bash

# Ubuntu GNOME 用 IBus + Rime（GNOME 原生集成，不需要设置 GTK_IM_MODULE / QT_IM_MODULE / XMODIFIERS）
# 注意：IBus Rime 用户配置目录是 ~/.config/ibus/rime
#       （Arch 的 fcitx5 是 ~/.local/share/fcitx5/rime，两个目录不同）
sudo apt install -y ibus ibus-rime git

# 安装雾凇拼音（rime-ice）到 IBus Rime 用户目录
mkdir -p ~/.config/ibus/rime
git clone --depth=1 https://github.com/iDvel/rime-ice.git /tmp/rime-ice
cp -r /tmp/rime-ice/* ~/.config/ibus/rime/
rm -rf /tmp/rime-ice

# 使用 IBus 作为输入法框架（GNOME 默认一般已是 ibus）
im-config -n ibus

# 之后在 GNOME 设置 → 键盘 → 输入源 中添加「中文（Rime）」
