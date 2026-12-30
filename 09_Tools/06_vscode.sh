#!/bin/bash
set -euo pipefail

# 对应 arch-notes/11_Tools/06_vscode.sh（Arch 用 AUR 的 visual-studio-code-bin）
# Ubuntu 官方源没有 VS Code，使用 Microsoft 官方 apt 源安装
# 如果 packages.microsoft.com 访问慢，可先给当前 shell 设置 http_proxy/https_proxy

# 添加微软软件源签名 key
sudo install -d -m 0755 /etc/apt/keyrings
curl -fsSL https://packages.microsoft.com/keys/microsoft.asc \
    | gpg --dearmor \
    | sudo tee /etc/apt/keyrings/microsoft.gpg >/dev/null
sudo chmod a+r /etc/apt/keyrings/microsoft.gpg

# 添加 VS Code apt 源
echo "deb [arch=amd64,arm64,armhf signed-by=/etc/apt/keyrings/microsoft.gpg] https://packages.microsoft.com/repos/code stable main" \
    | sudo tee /etc/apt/sources.list.d/vscode.list >/dev/null

sudo apt update
sudo apt install -y code

code --version | head -n 1
