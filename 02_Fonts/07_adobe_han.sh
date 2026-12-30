# Ubuntu 源里没有思源黑体/宋体，下载 Adobe 官方 CN 子集到用户字体目录
mkdir -p ~/.local/share/fonts/source-han

curl -L -o /tmp/SourceHanSansCN.zip https://github.com/adobe-fonts/source-han-sans/releases/download/2.005R/19_SourceHanSansCN.zip
curl -L -o /tmp/SourceHanSerifCN.zip https://github.com/adobe-fonts/source-han-serif/releases/download/2.003R/14_SourceHanSerifCN.zip

unzip -o /tmp/SourceHanSansCN.zip -d ~/.local/share/fonts/source-han
unzip -o /tmp/SourceHanSerifCN.zip -d ~/.local/share/fonts/source-han

rm -f /tmp/SourceHanSansCN.zip /tmp/SourceHanSerifCN.zip

fc-cache -fv
