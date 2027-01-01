#!/bin/bash
set -euo pipefail

# 安装 C/C++ 开发工具链（对应 Arch 的 gcc gdb clang cmake）
# Ubuntu 上 build-essential 已包含 gcc/g++/make 等基础工具。
sudo apt update
sudo apt install -y build-essential gdb clang cmake

# 验证版本
gcc --version | head -n 1
g++ --version | head -n 1
gdb --version | head -n 1
clang --version | head -n 1
cmake --version | head -n 1
