# 霞鹜文楷不在 Ubuntu 源里，下载 GitHub Release 的 TTF
mkdir -p ~/.local/share/fonts/lxgw-wenkai

for f in LXGWWenKai-Regular.ttf LXGWWenKai-Light.ttf LXGWWenKai-Medium.ttf \
         LXGWWenKaiMono-Regular.ttf LXGWWenKaiMono-Light.ttf LXGWWenKaiMono-Medium.ttf; do
  curl -L -o "$HOME/.local/share/fonts/lxgw-wenkai/$f" "https://github.com/lxgw/LxgwWenKai/releases/download/v1.530/$f"
done

fc-cache -fv
