#!/bin/bash
set -euo pipefail

# 安装 nvm（Node Version Manager）并配置 bash/zsh 懒加载
# 用法：
#   ./06_Development/02_install_nvm.sh          # 安装 nvm 并安装 Node LTS（默认）
#   ./06_Development/02_install_nvm.sh 22       # 安装指定大版本 / 版本号
# 如果 GitHub 或 nodejs.org 下载慢，可先开启代理：
#   export http_proxy=http://127.0.0.1:1080 https_proxy=http://127.0.0.1:1080
NODE_VERSION="${1:-lts/*}"
NVM_DIR="${NVM_DIR:-$HOME/.nvm}"
export NVM_DIR

# 没有 nvm 时从 GitHub 克隆并切换到最新 tag；已安装则跳过克隆
if [ ! -s "$NVM_DIR/nvm.sh" ]; then
    if [ -d "$NVM_DIR" ] && [ -n "$(ls -A "$NVM_DIR" 2>/dev/null)" ]; then
        echo "$NVM_DIR 已存在且非空，但其中没有 nvm.sh，请先检查该目录。" >&2
        exit 1
    fi
    git clone https://github.com/nvm-sh/nvm.git "$NVM_DIR"
    latest_tag=$(git -C "$NVM_DIR" describe --tags --abbrev=0 --match 'v[0-9]*')
    git -C "$NVM_DIR" checkout "$latest_tag"
fi

# 写入 bash / zsh 配置：node/npm 常驻 PATH，nvm 函数按需懒加载
# 已存在 NVM_DIR 配置时跳过，避免重复追加。
add_nvm_block() {
    local rc_file="$1"
    touch "$rc_file"
    if grep -q 'NVM_DIR' "$rc_file"; then
        echo "$rc_file 已包含 NVM_DIR 配置，跳过。"
        return
    fi
    cat >> "$rc_file" <<'EOF'

# nvm（懒加载版）
# node/npm 常驻 PATH，只懒加载 nvm 函数本身，避免每次启动 source 整个 nvm.sh。
# 取已安装的最高版本作为默认 Node。
export NVM_DIR="$([ -z "${XDG_CONFIG_HOME-}" ] && printf %s "${HOME}/.nvm" || printf %s "${XDG_CONFIG_HOME}/nvm")"

if [ -d "$NVM_DIR/versions/node" ]; then
  _nvm_ver=$(command ls -1 "$NVM_DIR/versions/node" 2>/dev/null | sort -V | tail -1)
  [ -n "$_nvm_ver" ] && export PATH="$NVM_DIR/versions/node/$_nvm_ver/bin:$PATH"
  unset _nvm_ver
fi

nvm() {
  unset -f nvm
  [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
  nvm "$@"
}
EOF
}

add_nvm_block "$HOME/.bashrc"
add_nvm_block "$HOME/.zshrc"

# 在当前脚本会话中加载 nvm 并安装 Node（默认 LTS）
. "$NVM_DIR/nvm.sh"
nvm install "$NODE_VERSION"
nvm alias default "$NODE_VERSION"
nvm use "$NODE_VERSION"

echo "nvm: $(nvm --version)"
echo "node: $(node --version)"
echo "npm: $(npm --version)"
