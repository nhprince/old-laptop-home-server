#!/usr/bin/env bash
set -Eeuo pipefail

section() {
  printf '\n\033[1m%s\033[0m\n' "$1"
}

section "SYSTEM"
if command -v hostnamectl >/dev/null 2>&1; then hostnamectl; else hostname; fi
if command -v lsb_release >/dev/null 2>&1; then lsb_release -a 2>/dev/null || true; fi

section "UPTIME AND LOAD"
uptime

section "MEMORY"
free -h

section "DISK"
df -hT /

section "NETWORK INTERFACES"
ip -brief address 2>/dev/null || ip address

section "DEFAULT ROUTE"
ip route

section "SSH SERVICE"
if command -v systemctl >/dev/null 2>&1; then
  systemctl is-active ssh 2>/dev/null || true
  systemctl is-enabled ssh 2>/dev/null || true
fi

printf '\nDiagnostic only: this script does not change server configuration.\n'
