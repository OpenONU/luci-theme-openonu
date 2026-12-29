<div align="center">

<img src="htdocs/luci-static/openonu/logo_1024.png" width="88" height="88" alt="OpenONU Logo" />

# luci-theme-openonu

**Modern Frosted-Glass LuCI Theme with Pop-Out Tabbed Module Manager & Instant Search**

**English** | [简体中文](README.zh-CN.md)

[![Arch](https://img.shields.io/badge/Architecture-all%20(Universal)-394eff?style=flat-square)](#installation)
[![LuCI](https://img.shields.io/badge/LuCI-ucode%20(OpenWrt%2023.05%2B%20%2F%2024.10%2B%20%2F%2025%2B)-1f2da0?style=flat-square)](#compatibility)
[![Release](https://img.shields.io/github/v/release/OpenONU/luci-theme-openonu?style=flat-square&color=007f39)](https://github.com/OpenONU/luci-theme-openonu/releases)
[![License](https://img.shields.io/badge/License-Apache--2.0-404042?style=flat-square)](#license)

</div>
<img width="1306" height="876" alt="Screenshot 2026-12-14 114444" src="https://github.com/user-attachments/assets/ae041ba3-bfa4-439d-9ee3-a5ae53ac349e" />
<img width="1309" height="870" alt="Screenshot 2026-12-14 114518" src="https://github.com/user-attachments/assets/d9ae6af4-9a13-4a00-89aa-f198762f6386" />
---

## Features

- **Translucent Pop-Out Tabbed Module Manager**: Click any topbar category or the **Modules** button to open a frosted-glass (`backdrop-filter: blur(34px)`) panel with vertical glowing category tabs on the left and modular feature cards on the right.
- **Instant Global Search (`Ctrl / ⌘ + K`)**: Real-time fuzzy search across all LuCI categories and pages in English and Chinese with full keyboard navigation (`↑` `↓` `Enter` `Esc`).
- **One-Click Dark / Light Mode**: Instant appearance switch in the topbar (defaults to deep-graphite dark mode, zero-flash first paint, and syncs `data-darkmode` for third-party LuCI plugins).
- **Centered Frosted Login Screen**: Clean glassmorphism login card with ambient top glow and full support for LuCI auth plugins.
- **100% Offline & Universal (`PKG_ARCH:=all`)**: Zero external CDN requests; works across all CPU architectures (`x86_64`, `aarch64`, `mips`, `arm`, `riscv64`).

---

## Installation

### Method 1: One-Line SSH Install (Recommended · Works on Both `apk` & `opkg` Firmwares)

Connect to your router via SSH and run:

~~~sh
sh -c "$(wget -qO- https://github.com/OpenONU/luci-theme-openonu/releases/latest/download/install.sh)"
~~~

*(Or with `curl`: `curl -fsSL https://github.com/OpenONU/luci-theme-openonu/releases/latest/download/install.sh | sh`)*

Refresh your browser (`Ctrl + F5`) and the **OpenONU** theme will be active immediately without rebooting.

### Method 2: LuCI Web UI Upload (`.ipk` for OpenWrt 23.05 / 24.10 & ImmortalWrt)

1. Download `luci-theme-openonu_*_all.ipk` from [**Releases**](https://github.com/OpenONU/luci-theme-openonu/releases).
2. Open your router's LuCI page → **System → Software → Upload Package…**, select the `.ipk` file, and click **Install**.
3. Refresh your browser (`Ctrl + F5`).

### Method 3: Compile into Your Custom OpenWrt / ImmortalWrt Firmware

From your OpenWrt source root directory:

~~~bash
git clone https://github.com/OpenONU/luci-theme-openonu.git package/luci-theme-openonu
~~~

Or add to `configs/.config`:

~~~ini
CONFIG_PACKAGE_luci-theme-openonu=y
~~~

Then run `make defconfig && make package/luci-theme-openonu/compile V=s`.

---

## Optional: Disable Homepage Live Telemetry

Live telemetry automatically pauses and hides itself whenever you switch to another LuCI theme. To also disable it while using the OpenONU theme:

~~~sh
uci set luci.main.openonu_telemetry='0'
uci commit luci
~~~

To restore default auto mode, run `uci delete luci.main.openonu_telemetry && uci commit luci`.

---

## License

Released under the **Apache-2.0** license.
