#!/bin/bash
set -euo pipefail

# 安装 GNOME Shell 扩展 Deja Window（extension id: 9024）
# 作用：记住并恢复每个应用窗口的大小、位置、工作区、最大化状态；
#       可按 WM_CLASS/窗口标题配置规则并锁定（Locked），实现每次打开固定默认大小。
# UUID: deja-window@mcast.gnomext.com
# 支持 GNOME 46-51（包括 Ubuntu 26.04 的 GNOME 50）
#
# 注意：
#   1. 如果 extensions.gnome.org 访问慢，可先在当前 shell 开启代理：
#      export http_proxy=http://127.0.0.1:1080 https_proxy=http://127.0.0.1:1080
#   2. 新安装的用户扩展需要注销并重新登录一次 GNOME 会话后才会被 Shell 加载。
#   3. 登录后可在终端运行 `gnome-extensions prefs deja-window@mcast.gnomext.com`
#      打开设置界面，或在窗口标题栏右键菜单里配置规则。

UUID="deja-window@mcast.gnomext.com"

for cmd in curl gnome-extensions unzip /usr/bin/python3; do
    if ! command -v "$cmd" >/dev/null 2>&1 && [ ! -x "$cmd" ]; then
        echo "缺少命令: $cmd" >&2
        exit 1
    fi
done

# 查询扩展商店：根据当前 GNOME Shell 主版本获取兼容的最新版本下载地址
shell_major=$(gnome-shell --version 2>/dev/null | awk '{print $3}' | cut -d. -f1)
if [ -z "$shell_major" ]; then
    echo "无法检测 GNOME Shell 版本。" >&2
    exit 1
fi

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

info_url="https://extensions.gnome.org/extension-info/?uuid=${UUID}&shell_version=${shell_major}"
info_file="$tmpdir/info.json"
curl -fsSL "$info_url" -o "$info_file"

download_url=$(/usr/bin/python3 - "$info_file" <<'PY'
import json
import sys

try:
    with open(sys.argv[1], encoding='utf-8') as f:
        data = json.load(f)
    url = data.get('download_url', '')
    if not url:
        raise ValueError('download_url 为空（当前 GNOME 版本可能不兼容）')
    print(url)
except Exception as exc:
    print(f"解析扩展信息失败: {exc}", file=sys.stderr)
    sys.exit(1)
PY
)

zip_file="$tmpdir/deja-window.shell-extension.zip"
curl -fsSL "https://extensions.gnome.org${download_url}" -o "$zip_file"

# 安装到 ~/.local/share/gnome-shell/extensions/<UUID>
gnome-extensions install --force "$zip_file"

# 确保用户扩展总开关开启，并把 UUID 加入 enabled-extensions / 移出 disabled-extensions
gsettings set org.gnome.shell disable-user-extensions false
/usr/bin/python3 - "$UUID" <<'PY'
import sys
import gi

gi.require_version('Gio', '2.0')
from gi.repository import Gio

uuid = sys.argv[1]
shell = Gio.Settings.new('org.gnome.shell')

enabled = [x for x in shell.get_strv('enabled-extensions') if x != uuid]
enabled.append(uuid)
shell.set_strv('enabled-extensions', enabled)

disabled = [x for x in shell.get_strv('disabled-extensions') if x != uuid]
shell.set_strv('disabled-extensions', disabled)
PY

# 如果当前会话已经识别到扩展（例如重复运行/升级），直接启用；
# 首次安装时 GNOME Shell 只在登录时扫描新扩展，需注销重新登录。
if gnome-extensions info "$UUID" >/dev/null 2>&1; then
    gnome-extensions enable "$UUID" >/dev/null 2>&1 || true
    echo "Deja Window 已安装并启用。"
    echo "打开设置：gnome-extensions prefs $UUID"
else
    echo "Deja Window 已安装并加入 enabled-extensions。"
    echo "GNOME Shell 只在登录时扫描新扩展，请注销并重新登录（或重启）后生效。"
    echo "重新登录后可在窗口标题栏右键菜单配置规则，或运行："
    echo "  gnome-extensions prefs $UUID"
fi
