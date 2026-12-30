#!/bin/bash
set -euo pipefail

# 安装 proxychains4，并创建用户级配置 ~/.proxychains/proxychains.conf
#
# 使用前请确认 Hiddify / Privoxy 正在运行，并确认本地代理端口：
#   ss -ltnp | grep -E 'hiddify|privoxy|1080|12334'
#
# 生成的配置默认值说明：
#   dynamic_chain      : 跳过不可用代理，至少使用一个可用代理
#                        （strict_chain 严格按顺序，random_chain 随机选择）
#   proxy_dns          : 通过代理解析 DNS，避免 DNS 泄露
#   remote_dns_subnet 224 : proxy_dns 使用的内部网段
#   tcp_read_time_out / tcp_connect_time_out : 超时时间（毫秒）
#   quiet_mode         : 不显示 proxychains4 启动提示
#   [ProxyList]        : 默认 http 127.0.0.1 1080（Privoxy，与 proxy_on 一致）
#                        如果 Hiddify 直接提供 SOCKS5/mixed 端口，可改成：
#                        socks5 127.0.0.1 12334
#
# 使用方式：
#   proxychains4 -f ~/.proxychains/proxychains.conf curl https://ifconfig.me
#   proxychains4 -f ~/.proxychains/proxychains.conf git clone https://github.com/xxx/yyy.git
#   proxychains4 -f ~/.proxychains/proxychains.conf zsh
#   （快捷别名 alias pc 由 Dotfiles 的 shell 配置统一管理，本脚本不修改 ~/.bashrc / ~/.zshrc）
#
# 注意：proxychains4 依赖 LD_PRELOAD，只对动态链接程序有效；
#      静态编译的 Go 程序、部分 AppImage、UDP/QUIC 可能不生效。
#      不要和 proxy_on 同时使用，也不要通过它运行 sudo / setuid 程序。

# 安装 proxychains4（Ubuntu 26.04 官方源已有）
sudo apt update
sudo apt install -y proxychains4

# 创建配置目录
mkdir -p "$HOME/.proxychains"
CONF="$HOME/.proxychains/proxychains.conf"

# 仅在配置不存在时生成，避免覆盖用户已经调好的配置
if [ ! -f "$CONF" ]; then
    cat > "$CONF" <<'EOF'
dynamic_chain
proxy_dns
remote_dns_subnet 224
tcp_read_time_out 15000
tcp_connect_time_out 8000
quiet_mode

[ProxyList]
http 127.0.0.1 1080
EOF
    chmod 600 "$CONF"
    echo "已创建配置：$CONF"
else
    echo "配置已存在，保留原文件：$CONF"
fi

# 不修改 ~/.bashrc / ~/.zshrc：快捷别名等 shell 配置统一由 Dotfiles 管理。
# 如需临时快捷方式，可在 Dotfiles 的 shell 配置里加入：
#   alias pc='proxychains4 -f ~/.proxychains/proxychains.conf -q'

echo "proxychains4 安装完成。"
echo "配置：$CONF"
echo "使用示例：proxychains4 -f ~/.proxychains/proxychains.conf curl https://ifconfig.me"
