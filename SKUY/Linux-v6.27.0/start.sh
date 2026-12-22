#!/usr/bin/env bash
set -euo pipefail

APP_DIR="/opt/skuy"
XMRIG="$APP_DIR/xmrig"
CONFIG="$APP_DIR/config.json"
DOWNLOADER_SCRIPT="$APP_DIR/get-xmrig.sh"

if [[ ! -r "$CONFIG" ]]; then
    echo "SKUY: configuration file is missing or unreadable: $CONFIG" >&2
    exit 1
fi

if [[ ! -x "$XMRIG" ]]; then
    if [[ ! -x "$DOWNLOADER_SCRIPT" ]]; then
        echo "SKUY: XMRig downloader is missing: $DOWNLOADER_SCRIPT" >&2
        exit 1
    fi
    echo "SKUY: XMRig binary not found; downloading official v6.27.0 Linux static x64 release."
    "$DOWNLOADER_SCRIPT" "$XMRIG"
fi

TOTAL_THREADS="$(getconf _NPROCESSORS_ONLN 2>/dev/null || nproc)"
USE_THREADS=$(( TOTAL_THREADS * 75 / 100 ))
(( USE_THREADS < 1 )) && USE_THREADS=1

echo "SKUY Monero miner starting"
echo "Logical CPUs: $TOTAL_THREADS | Mining threads: $USE_THREADS (75%)"
echo "Press Ctrl+C to stop mining."
exec "$XMRIG" --config="$CONFIG" --threads="$USE_THREADS"
