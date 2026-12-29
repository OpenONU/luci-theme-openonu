#!/bin/sh
set -e

REPO="OpenONU/luci-theme-openonu"
TAR_URL="https://github.com/${REPO}/releases/latest/download/luci-theme-openonu_rootfs.tar.gz"

echo "==> Installing OpenONU LuCI Theme..."
TMP_TAR="/tmp/luci-theme-openonu_rootfs.tar.gz"

if command -v curl >/dev/null 2>&1; then
	curl -fsSL "$TAR_URL" -o "$TMP_TAR"
elif command -v wget >/dev/null 2>&1; then
	wget -qO "$TMP_TAR" "$TAR_URL"
else
	echo "Error: curl or wget is required." >&2
	exit 1
fi

MISSING_MODS=""
[ ! -e /usr/lib/ucode/uloop.so ] && MISSING_MODS="$MISSING_MODS ucode-mod-uloop"
[ ! -e /usr/lib/ucode/uci.so ] && MISSING_MODS="$MISSING_MODS ucode-mod-uci"
if [ -n "$MISSING_MODS" ]; then
	if command -v apk >/dev/null 2>&1; then
		apk add $MISSING_MODS 2>/dev/null || true
	elif command -v opkg >/dev/null 2>&1; then
		opkg update 2>/dev/null && opkg install $MISSING_MODS 2>/dev/null || true
	fi
fi

tar -xzf "$TMP_TAR" -C /
rm -f "$TMP_TAR"

if [ -x /etc/uci-defaults/99_luci-theme-openonu ]; then
	/etc/uci-defaults/99_luci-theme-openonu
	rm -f /etc/uci-defaults/99_luci-theme-openonu
fi

[ -x /etc/init.d/rpcd ] && /etc/init.d/rpcd restart >/dev/null 2>&1 || true

echo "==> OpenONU theme installed and activated! Refresh your browser (Ctrl+F5)."
