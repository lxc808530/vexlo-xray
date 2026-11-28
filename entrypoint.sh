#!/bin/sh
set -e

UUID="${UUID:?UUID env var is required}"
WS_PATH="${WS_PATH:-/ray}"
PORT="${PORT:-8080}"

sed -e "s|__UUID__|${UUID}|g" \
    -e "s|__WS_PATH__|${WS_PATH}|g" \
    -e "s|__PORT__|${PORT}|g" \
    /etc/xray/config.template.json > /etc/xray/config.json

exec /usr/local/bin/xray run -c /etc/xray/config.json
