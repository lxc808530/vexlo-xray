# vexlo-xray

Personal-use Xray node for Vexlo Cloud (free Starter tier).

- Protocol: VLESS + WebSocket, TLS terminated by Vexlo's automatic HTTPS subdomain.
- The container listens on `$PORT` (defaults to 8080) and serves WebSocket at `$WS_PATH`.

## Required environment variables (set in the Vexlo dashboard, never commit them)

- `UUID` — the VLESS client id (generate with `uuidgen`)
- `WS_PATH` — optional, defaults to `/ray`
- `PORT` — optional, defaults to `8080` (Vexlo may inject its own)

## Files

- `Dockerfile` — builds Xray from the official release on Alpine
- `entrypoint.sh` — renders `config.json` from the environment and starts Xray
- `config.template.json` — Xray config template (`__UUID__`, `__WS_PATH__`, `__PORT__` are substituted at startup)
