#!/bin/bash
set -euo pipefail

# 复制雾凇拼音自定义配置到 IBus Rime 用户目录
dir=$(
  cd "$(dirname "$0")"
  pwd -P
)

mkdir -p ~/.config/ibus/rime
cp "$dir"/config/* ~/.config/ibus/rime/

# 更新时间戳，确保 Rime 认为 default.custom.yaml 比 build/ 新并重新部署
touch ~/.config/ibus/rime/default.custom.yaml

# 重启 IBus 会触发 Rime 重新部署（全量构建可能需要几秒钟）
ibus restart

# 等待部署完成并检查关键配置是否真正生效
build_file="$HOME/.config/ibus/rime/build/default.yaml"
ok=0
for _ in $(seq 1 30); do
  sleep 1
  if grep -q 'page_size: 7' "$build_file" 2>/dev/null &&
     grep -q 'accept: comma' "$build_file" 2>/dev/null &&
     grep -q 'accept: period' "$build_file" 2>/dev/null; then
    ok=1
    break
  fi
done

if [ "$ok" -eq 1 ]; then
  echo "Rime 配置已生效：7 个候选词，, / . 翻页。"
else
  echo "警告：Rime 部署后仍未检测到 page_size: 7 或 , / . 翻页绑定。" >&2
  echo "请检查 /tmp/rime.ibus.ERROR 和 /tmp/rime.ibus.WARNING。" >&2
  exit 1
fi
