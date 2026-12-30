# ubuntu-notes

Ubuntu 26.04 从 Live 安装完成后的分步配置脚本。

目录表示分类，**脚本序号表示建议执行顺序**。以下顺序适用于全新安装 Ubuntu 26.04 桌面版并首次进入桌面之后，当前已经配置好的机器不需要重跑。

## 分步安装顺序

| 步骤 | 脚本 | 说明 |
| --- | --- | --- |
| 01 | `00_System/01_un_snap.sh` | 禁用并卸载 snap（放在最前面，避免后续 apt 安装重新带入 snap） |
| 02 | `00_System/02_set_local_time.sh` | 设置 RTC 为本地时间并开启 NTP 同步 |
| 03 | `00_System/03_homebrew.sh` | 安装 Homebrew 并写入 bash/zsh 的 PATH；之后新开终端生效 |
| 04 | `00_System/04_disable_networkd_wait.sh` | 关闭 `systemd-networkd-wait-online`，减少开机等待 |
| 05 | `01_Desktop/05_GNOME.sh` | 安装 Extension Manager，设置新窗口居中及 Alt+Tab / Super+Tab 跨工作区切换；之后可在扩展管理器里额外安装 Just Perfection、Blur my Shell |
| 05b | `01_Desktop/06_deja-window.sh` | 安装 Deja Window 扩展（记住/固定各应用窗口大小与位置）；安装后需注销重登一次 |
| 06 | `02_Fonts/06_google_han.sh` | 安装 Noto CJK 与 Emoji 字体 |
| 07 | `02_Fonts/07_adobe_han.sh` | 下载并安装思源黑体 / 思源宋体 CN（GitHub 下载，网络慢时先开代理） |
| 08 | `02_Fonts/08_wqy_han.sh` | 安装文泉驿字体 |
| 09 | `02_Fonts/09_maple-mono.sh` | 通过 Homebrew cask 安装 Maple Mono / NF CN 字体 |
| 10 | `02_Fonts/10_lxgw-wenkai.sh` | 下载并安装霞鹜文楷（GitHub Release） |
| 11 | `03_Rime/11_ice_rime.sh` | 安装 IBus + Rime，并部署雾凇拼音到 `~/.config/ibus/rime` |
| 12 | `03_Rime/12_config_rime.sh` | 应用 Rime 自定义配置并校验 7 个候选词、`,` / `.` 翻页；之后在 GNOME 设置 → 键盘 → 输入源中添加「中文（Rime）」 |
| 13 | `04_Hardware/13_NVIDIA.sh` | 安装推荐的 NVIDIA 驱动并隐藏重复的 NVIDIA 自启动项；完成后**重启** |
| 14 | `04_Hardware/14_ASUS_Control.sh` | 重启后运行：安装 asusctl + ROG Control Center，停用 power-profiles-daemon，设置 60% 电池上限。需要 Homebrew；安装 casks 时会请求 sudo 密码 |
| 15 | `05_Apps/15_QQMusic.sh` | 先把 `qqmusic_1.1.8_amd64.deb` 放到 `~/Downloads`，再运行安装并修复 GPU 沙箱导致无法启动的问题 |
| 16 | `06_AI/16_opencode.sh` | 通过 Homebrew 安装 OpenCode v2 |

### 备选脚本

- `04_Hardware/optional_ASUS_Battery_Limit.sh`：不安装 asusctl 时，仅通过 sysfs + udev 设置电池充电上限（默认 60%）。与步骤 14 二选一，不要同时使用。

## 目录结构

- `00_System/`：系统基础设置（01-04）
- `01_Desktop/`：GNOME 桌面（05）
- `02_Fonts/`：字体（06-10）
- `03_Rime/`：IBus + Rime 输入法及配置（11-12）
- `04_Hardware/`：NVIDIA 驱动、ASUS 硬件控制（13-14 及备选脚本）
- `05_Apps/`：桌面应用（15）
- `06_AI/`：AI 工具（16）
- `07_Development/`：开发工具（暂按局部编号）
  - `01_install_c_tools.sh`：安装 build-essential / gdb / clang / cmake
  - `02_install_nvm.sh`：安装 nvm 并配置 bash/zsh 懒加载，默认安装 Node LTS（可传版本号）
- `08_Network/`：网络与代理（暂按局部编号）
  - `01_proxychains4.sh`：安装 proxychains4，生成 `~/.proxychains/proxychains.conf`
- `09_Tools/`：常用工具（对应 arch-notes/11_Tools，局部编号）
  - `01_zip.sh`：`p7zip` 在 Ubuntu 26.04 改为 `7zip`
  - `02_unzip.sh`：`unzip`
  - `03_eza.sh`：`eza`
  - `04_emacs.sh`：`emacs`（Ubuntu 源为 30.2）
  - `05_nvim.sh`：`vim`、`neovim`、`wl-clipboard`、`fd-find`（并创建 `~/.local/bin/fd` 软链）
  - `06_vscode.sh`：添加 Microsoft 官方 apt 源并安装 `code`
  - `07_gimp.sh`：`gimp`（Ubuntu 源为 3.2）
  - `08_obs.sh`：`obs-studio` + GNOME portal，创建 `~/Videos/Record`
  - `96_fastfetch.sh`：`fastfetch` + `lolcat`
  - `97_cava.sh`：`cava`
  - `98_cmatrix.sh`：`cmatrix`（Arch 的 cmatrix-git 在 Ubuntu 源对应稳定版 cmatrix）
  - `git_default_editor.sh`：`git config --global core.editor emacs`
- `10_Terminal/`：终端与 Shell 环境（对应 arch-notes/12_Terminal，局部编号）
  - `00_kitty.sh`：安装 kitty（配置和主题由 Dotfiles 管理）
  - `00_set_default_terminal.sh`：把 kitty 设为 GNOME / xdg-terminal-exec 默认终端
  - `01_install_zsh.sh`：安装 zsh 并创建 `~/.cache/zsh`
  - `02_install_ohmyzsh.sh`：安装 Oh My Zsh（交互式，会修改默认 shell / `.zshrc`）
  - `03_install_ohmyposh.sh`：通过 Homebrew 安装 oh-my-posh，并软链到 `~/.local/bin`
  - `04_fzf.sh`：安装 fzf
  - `05_zoxide.sh`：安装 zoxide（配置由 Dotfiles 管理）
  - `06_fzf-tab.sh`：克隆 fzf-tab、zsh-autosuggestions、zsh-syntax-highlighting 到 Oh My Zsh 自定义插件目录
  - `98_install_dracula_theme.sh`：Ptyxis 已内置 Dracula，脚本只检测提示；若安装了 Konsole 才下载其配色
  - `99_install_powerlevel10k.sh`：克隆 powerlevel10k 主题到 Oh My Zsh 自定义主题目录
- `11_Media/`：媒体相关（对应 arch-notes/13_Media，局部编号）
  - `02_install_vlc.sh`：安装 VLC（QQMusic 见 `05_Apps/15_QQMusic.sh`，cava 见 `09_Tools/97_cava.sh`）

`zsh_profile`：zsh 代理函数配置片段（`proxy_on` / `proxy_off` / `proxy_status` 等）。
