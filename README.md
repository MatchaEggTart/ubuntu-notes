# ubuntu-notes

Ubuntu 26.04 配置脚本：从安装好 Ubuntu Live 开始，按阶段目录一步步执行。

- **顶层目录序号表示安装阶段顺序**（01 → 13）
- **每个分类目录内的 sh 序号都从 01 开始连续编号**
- 适用于 Ubuntu Live Desktop，也适用于无图形界面的 Ubuntu Live Server / minimal（`01_System/02_install_ubuntu_desktop.sh` 会按需补装桌面）

以下顺序对应当前已经配置好的机器时无需重跑。

## 01_System

| 脚本 | 说明 |
| --- | --- |
| `01_un_snap.sh` | 禁用并卸载 snap（必须最先执行，避免后续 apt 安装把 snapd 带回来） |
| `02_install_ubuntu_desktop.sh` | 无图形界面时安装 `ubuntu-desktop`（可传 `minimal` 安装 `ubuntu-desktop-minimal`）；已安装桌面元包会自动跳过；新装桌面后需重启进入 GDM |
| `03_set_local_time.sh` | 设置 RTC 为本地时间并开启 NTP 同步 |
| `04_homebrew.sh` | 安装 Homebrew 并写入 bash/zsh 的 PATH；之后新开终端生效 |
| `05_disable_networkd_wait.sh` | 关闭 `systemd-networkd-wait-online`，减少开机等待 |
| `06_disable_grub_memtest.sh` | 通过 `GRUB_DISABLE_MEMTEST=true` 隐藏 GRUB 菜单里的 Memory test 条目并重新生成 GRUB 配置 |

## 02_Desktop

| 脚本 | 说明 |
| --- | --- |
| `01_GNOME.sh` | 安装 Extension Manager，设置新窗口居中及 Alt+Tab / Super+Tab 跨工作区切换 |
| `02_deja-window.sh` | 安装 Deja Window 扩展（记住/固定各应用窗口大小与位置）；安装后需注销重登一次 |

## 03_Fonts

| 脚本 | 说明 |
| --- | --- |
| `01_google_han.sh` | 安装 Noto CJK 与 Emoji 字体 |
| `02_adobe_han.sh` | 下载并安装思源黑体 / 思源宋体 CN（GitHub 下载，网络慢时先开代理） |
| `03_wqy_han.sh` | 安装文泉驿字体 |
| `04_maple-mono.sh` | 通过 Homebrew cask 安装 Maple Mono / NF CN 字体 |
| `05_lxgw-wenkai.sh` | 下载并安装霞鹜文楷（GitHub Release） |

## 04_Terminal

| 脚本 | 说明 |
| --- | --- |
| `01_kitty.sh` | 安装 kitty 终端（配置和主题由 Dotfiles 管理） |
| `02_install_zsh.sh` | 安装 zsh 并创建 `~/.cache/zsh` |
| `03_install_ohmyzsh.sh` | 安装 Oh My Zsh（交互式，会修改默认 shell / `.zshrc`） |
| `04_install_ohmyposh.sh` | 通过 Homebrew 安装 oh-my-posh，并软链到 `~/.local/bin` |
| `05_fzf.sh` | 安装 fzf |
| `06_zoxide.sh` | 安装 zoxide（配置由 Dotfiles 管理） |
| `07_fzf-tab.sh` | 克隆 fzf-tab、zsh-autosuggestions、zsh-syntax-highlighting 到 Oh My Zsh 自定义插件目录 |
| `08_set_default_terminal.sh` | 把 kitty 设为 GNOME / xdg-terminal-exec 默认终端 |
| `09_dracula_theme.sh` | 可选：Ptyxis 已内置 Dracula 调色板，脚本只检测提示；若安装了 Konsole 才下载其配色 |
| `10_powerlevel10k.sh` | 可选：克隆 powerlevel10k 主题到 Oh My Zsh 自定义主题目录 |

## 05_Rime

| 脚本 | 说明 |
| --- | --- |
| `01_ice_rime.sh` | 安装 IBus + Rime，并部署雾凇拼音到 `~/.config/ibus/rime` |
| `02_config_rime.sh` | 应用 Rime 自定义配置并校验 7 个候选词、`,` / `.` 翻页；之后在 GNOME 设置 → 键盘 → 输入源中添加「中文（Rime）」 |

## 06_Development

| 脚本 | 说明 |
| --- | --- |
| `01_install_c_tools.sh` | 安装 build-essential / gdb / clang / cmake |
| `02_install_nvm.sh` | 安装 nvm 并配置 bash/zsh 懒加载，默认安装 Node LTS（可传版本号） |

## 07_Network

| 脚本 | 说明 |
| --- | --- |
| `01_proxychains4.sh` | 安装 proxychains4，生成 `~/.proxychains/proxychains.conf` |

## 08_Hardware

| 脚本 | 说明 |
| --- | --- |
| `01_NVIDIA.sh` | 安装推荐的 NVIDIA 驱动并隐藏重复的 NVIDIA 自启动项；完成后**重启** |
| `02_ASUS_Control.sh` | 重启后运行：安装 asusctl + ROG Control Center，停用 power-profiles-daemon，设置 60% 电池上限；需要 Homebrew |
| `03_ASUS_Battery_Limit.sh` | 备选：不安装 asusctl 时仅用 sysfs + udev 设置电池充电上限；与 `02_ASUS_Control.sh` 二选一 |

## 09_Tools

| 脚本 | 说明 |
| --- | --- |
| `01_zip.sh` | `p7zip` 在 Ubuntu 26.04 改为 `7zip` |
| `02_unzip.sh` | `unzip` |
| `03_eza.sh` | `eza` |
| `04_emacs.sh` | `emacs`（Ubuntu 源为 30.2） |
| `05_nvim.sh` | `vim`、`neovim`、`wl-clipboard`、`fd-find`（并创建 `~/.local/bin/fd` 软链） |
| `06_vscode.sh` | 添加 Microsoft 官方 apt 源并安装 `code` |
| `07_gimp.sh` | `gimp`（Ubuntu 源为 3.2） |
| `08_obs.sh` | `obs-studio` + GNOME portal，创建 `~/Videos/Record` |
| `09_fastfetch.sh` | `fastfetch` + `lolcat` |
| `10_cava.sh` | `cava` |
| `11_cmatrix.sh` | `cmatrix`（Arch 的 cmatrix-git 在 Ubuntu 源对应稳定版 cmatrix） |
| `12_git_default_editor.sh` | `git config --global core.editor emacs`（需先安装 Emacs） |

## 10_AI

| 脚本 | 说明 |
| --- | --- |
| `01_opencode.sh` | 通过 Homebrew 安装 OpenCode v2 |
| `02_skills.sh` | 安装全局 agent skills 到 `~/.agents/skills`（需先装 nvm/Node；同时安装 `python3-sympy`） |

## 11_Apps

| 脚本 | 说明 |
| --- | --- |
| `01_QQMusic.sh` | 先把 `qqmusic_1.1.8_amd64.deb` 放到 `~/Downloads`，再安装并修复 GPU 沙箱导致无法启动的问题 |

## 12_Media

| 脚本 | 说明 |
| --- | --- |
| `01_install_vlc.sh` | 安装 VLC（QQMusic 见 `11_Apps/01_QQMusic.sh`，cava 见 `09_Tools/10_cava.sh`） |

## 13_SSH

| 脚本 | 说明 |
| --- | --- |
| `01_create_ssh.sh` | 生成 GitHub 用 SSH key（交互输入邮箱） |

## 其他

- `zsh_profile`：zsh 代理函数配置片段（保留在仓库根目录；Dotfiles 中也有完整版 `.zsh_profile`）。

## 备注

- 目录编号是安装阶段顺序；每个目录内的脚本编号从 01 开始。
- Ubuntu 26.04 官方源的 Emacs 是 30.2，`shared/config/emacs` 会自动回退到 `markdown-mode`；Emacs 31 使用 `markdown-ts-mode`。
