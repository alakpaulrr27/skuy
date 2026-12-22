#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
SKUY_DIR="$(cd -- "$SCRIPT_DIR/.." && pwd)"
APP_DIR="/opt/skuy"
AUTOSTART_DIR="/etc/xdg/autostart"

if [[ "${EUID}" -ne 0 ]]; then
    echo "Run this installer with sudo: sudo $0" >&2
    exit 1
fi

if ! command -v python3 >/dev/null 2>&1; then
    echo "python3 is required to validate config.json." >&2
    exit 1
fi
python3 -m json.tool "$SKUY_DIR/config.json" >/dev/null

install -d -m 0755 "$APP_DIR" "$AUTOSTART_DIR"
install -m 0755 "$SCRIPT_DIR/get-xmrig.sh" "$APP_DIR/get-xmrig.sh"
install -m 0644 "$SKUY_DIR/config.json" "$APP_DIR/config.json"
install -m 0755 "$SCRIPT_DIR/start.sh" "$APP_DIR/start.sh"

# Fetch the official static Linux x86_64 release during installation.
"$APP_DIR/get-xmrig.sh" "$APP_DIR/xmrig"

install -m 0644 "$SCRIPT_DIR/xmrig-miner.desktop" "$AUTOSTART_DIR/skuy-xmrig.desktop"
chown -R root:root "$APP_DIR"
chmod 0755 "$APP_DIR"
chmod 0644 "$APP_DIR/config.json"
chmod 0755 "$APP_DIR/xmrig" "$APP_DIR/start.sh" "$APP_DIR/get-xmrig.sh"

echo "SKUY installed in $APP_DIR"
echo "Global GUI autostart installed in $AUTOSTART_DIR/skuy-xmrig.desktop"
echo "It starts visibly in a terminal when a supported desktop session logs in."
echo "To test now: /opt/skuy/start.sh"
