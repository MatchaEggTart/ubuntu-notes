# Maple Mono 不在 Ubuntu 源里，下载 GitHub Release 的 TTF 压缩包
mkdir -p ~/.local/share/fonts/maplemono

for f in MapleMono-TTF.zip MapleMono-NF-unhinted.zip MapleMono-NF-CN.zip MapleMono-NF-CN-unhinted.zip; do
  curl -L -o "/tmp/$f" "https://github.com/subframe7536/maple-font/releases/download/v7.9/$f"
  unzip -o "/tmp/$f" -d ~/.local/share/fonts/maplemono
  rm -f "/tmp/$f"
done

fc-cache -fv
