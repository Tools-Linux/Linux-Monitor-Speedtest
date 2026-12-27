#!/usr/bin/env bash
set -euo pipefail

INSTALL_DIR="/opt/linux-monitor-speedtest"
ACTION="${1:---install}"

case "$ACTION" in
  --install|install|--update|update)
    mkdir -p "$INSTALL_DIR"
    SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
    cp -f "$SCRIPT_DIR/manifest.json" "$INSTALL_DIR/manifest.json"
    cp -f "$SCRIPT_DIR/version.txt" "$INSTALL_DIR/version.txt"
    echo "[OK] Module Linux-Monitor Speedtest installé ($(cat "$INSTALL_DIR/version.txt"))"
    ;;
  --remove|remove|--uninstall|uninstall)
    rm -rf "$INSTALL_DIR"
    echo "[OK] Module Linux-Monitor Speedtest supprimé."
    ;;
  *)
    echo "Usage: sudo bash install.sh [--install|--update|--remove]"
    exit 1
    ;;
esac
