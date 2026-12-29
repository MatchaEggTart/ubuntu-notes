#!/bin/bash

dir=$(
  cd $(dirname $0)
  pwd -P
)

mkdir -p ~/.config/ibus/rime
cp $dir/config/* ~/.config/ibus/rime/

ibus restart
# 再在 Rime 输入法菜单里点一次「重新部署」
