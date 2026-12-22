#!/usr/bin/env bash
set -euo pipefail

if [[ "${EUID}" -ne 0 ]]; then
    echo "Run this uninstaller with sudo: sudo $0" >&2
    exit 1
fi

rm -f /etc/xdg/autostart/skuy-xmrig.desktop
rm -rf /opt/skuy

echo "SKUY Linux files and global GUI autostart entry removed."
echo "If a miner is currently running, stop it separately (Ctrl+C in its terminal)."
