#!/usr/bin/env bash
set -Eeuo pipefail

if ! command -v systemctl >/dev/null 2>&1; then
  echo "systemd is not available on this machine." >&2
  exit 1
fi

echo "=== cloudflared service ==="
systemctl status cloudflared --no-pager || true

echo
echo "=== recent cloudflared logs ==="
journalctl -u cloudflared -n 60 --no-pager || true

echo
echo "Diagnostic only: this script does not restart or reconfigure the Tunnel."
