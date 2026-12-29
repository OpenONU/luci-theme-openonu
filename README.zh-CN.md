<div align="center">

<img src="htdocs/luci-static/openonu/logo_1024.png" width="88" height="88" alt="OpenONU Logo" />

# luci-theme-openonu

**新一代毛玻璃弹出式选项卡 LuCI 主题（支持 `Ctrl+K` 全局秒搜与亮/暗双模瞬切）**

[English](README.md) | **简体中文**

[![Arch](https://img.shields.io/badge/Architecture-all%20(全架构通用)-394eff?style=flat-square)](#安装方法)
[![LuCI](https://img.shields.io/badge/LuCI-ucode%20(OpenWrt%2023.05%2B%20%2F%2024.10%2B%20%2F%2025%2B)-1f2da0?style=flat-square)](#安装方法)
[![Release](https://img.shields.io/github/v/release/OpenONU/luci-theme-openonu?style=flat-square&color=007f39)](https://github.com/OpenONU/luci-theme-openonu/releases)
[![License](https://img.shields.io/badge/License-Apache--2.0-404042?style=flat-square)](#开源协议)

</div>
<img width="1320" height="879" alt="Screenshot 2026-12-14 113944" src="https://github.com/user-attachments/assets/403e9c16-7ca9-4aeb-a9cb-8867200044df" />
<img width="1314" height="878" alt="Screenshot 2026-12-14 114006" src="https://github.com/user-attachments/assets/12ab6c8b-13eb-4d5f-a0e8-f3975ef30103" />
---

## 核心特性

- **弹出式半透明磨砂选项卡模块管理**：点击顶栏分类或 **Modules** 按钮，平滑弹出毛玻璃（`backdrop-filter: blur(34px)`）模块化面板——左侧为垂直发光分类选项卡，右侧为带矢量图标的模块功能卡片网格，一键直达任意配置页。
- **`Ctrl / ⌘ + K` 全局实时秒搜**：支持中英文关键词跨模块实时模糊搜索，支持键盘 `↑` `↓` 选择、`Enter` 直达、`Esc` 秒关。
- **顶栏一键亮 / 暗双模切换**：默认深空石墨暗黑模式，首屏同步渲染零白屏闪烁，并自动同步 `data-darkmode` 属性完美适配所有第三方 LuCI 插件。
- **居中磨砂玻璃登录页 + 移动端自适应**：无论电脑端还是手机浏览器访问，均具备原生应用级交互体验。
- **100% 离线零外部依赖 & 全架构通用 (`Architecture: all`)**：通吃 `x86_64`、`ARM64`、`MT7981/7986 (Filogic)`、`Airoha`、`高通 IPQ`、`Rockchip`、`MIPS` 等所有 OpenWrt / ImmortalWrt 固件。

---

## 安装方法

### 方法 1：SSH 一键安装（推荐 · 同时兼容新版 `apk` 与传统 `opkg` 固件）

SSH 登录路由器后台，粘贴运行下面 1 行命令即可自动下载、安装并立即激活（无需重启路由器）：

~~~sh
sh -c "$(wget -qO- https://github.com/OpenONU/luci-theme-openonu/releases/latest/download/install.sh)"
~~~

*(如果固件只装了 `curl`：`curl -fsSL https://github.com/OpenONU/luci-theme-openonu/releases/latest/download/install.sh | sh`)*

执行完直接按 **`Ctrl + F5`** 刷新浏览器即可看到全新的 **OpenONU** 界面！

### 方法 2：LuCI 网页后台直接上传 `.ipk` 安装（适用于 OpenWrt 23.05 / 24.10 及 ImmortalWrt）

1. 前往 [**Releases 页面**](https://github.com/OpenONU/luci-theme-openonu/releases) 下载 `luci-theme-openonu_*_all.ipk`；
2. 打开路由器 LuCI 后台 → **「系统 → 软件包 → 上传软件包…」**，选择刚下载的 `.ipk` 文件点击安装；
3. 安装完成后刷新浏览器即可（也可在「系统 → 系统 → 语言和界面」中自由切换主题）。

### 方法 3：编译进你自己的 OpenWrt / ImmortalWrt 固件

在你的固件源码根目录下执行：

~~~bash
git clone https://github.com/OpenONU/luci-theme-openonu.git package/luci-theme-openonu
~~~

然后在 `.config` 中加入（或在 `make menuconfig` 的 `LuCI -> 2. Themes` 下勾选）：

~~~ini
CONFIG_PACKAGE_luci-theme-openonu=y
~~~

---

## 可选：关闭首页实时遥测面板

切换到其他 LuCI 主题时，首页实时遥测会自动隐藏并停止后台 `rpcd` 2 秒采样。若希望在使用 OpenONU 主题时也关闭该面板，可执行：

~~~sh
uci set luci.main.openonu_telemetry='0'
uci commit luci
~~~

恢复默认（随主题自动启停）只需执行 `uci delete luci.main.openonu_telemetry && uci commit luci`。

---

## 开源协议

基于 **Apache-2.0** 协议开源发布。
