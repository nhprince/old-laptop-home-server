#!/usr/bin/env bash
set -Eeuo pipefail

DOMAIN="${1:-}"
CA_FILE="${2:-}"

if [[ -z "$DOMAIN" ]]; then
  echo "Usage: $0 YOUR_DOMAIN [PATH_TO_ORIGIN_CA_PEM]" >&2
  exit 2
fi

if ! command -v curl >/dev/null 2>&1; then
  echo "curl is required. Install it with: sudo apt install curl" >&2
  exit 1
fi

echo "Checking local HTTP origin for $DOMAIN ..."
curl --max-time 8 --resolve "$DOMAIN:80:127.0.0.1" \
  -sS -o /dev/null -w "HTTP status: %{http_code}\n" "http://$DOMAIN/" || true

echo
echo "Checking local HTTPS origin for $DOMAIN ..."
if [[ -n "$CA_FILE" ]]; then
  if [[ ! -r "$CA_FILE" ]]; then
    echo "CA file is not readable: $CA_FILE" >&2
    exit 1
  fi
  curl --max-time 8 --cacert "$CA_FILE" --resolve "$DOMAIN:443:127.0.0.1" \
    -sS -o /dev/null -w "HTTPS status: %{http_code}\n" "https://$DOMAIN/"
else
  curl --max-time 8 --resolve "$DOMAIN:443:127.0.0.1" \
    -sS -o /dev/null -w "HTTPS status: %{http_code}\n" "https://$DOMAIN/"
fi
