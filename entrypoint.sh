#!/usr/bin/env bash
set -euo pipefail

# VLESS + TCP (no WS, no TLS) on port 5432
# Behind Railway TCP proxy sakura.proxy.rlwy.net:17505 -> :5432 (internal)

UUID="${UUID:-8f2c1e6a-4b7d-4a9e-b3f1-c5d8e7a91234}"
PORT="${PORT:-5432}"

cat > /app/xray/config.json <<EOF
{
  "log": {"loglevel": "warning"},
  "inbounds": [
    {
      "port": ${PORT},
      "listen": "0.0.0.0",
      "protocol": "vless",
      "settings": {
        "clients": [{"id": "${UUID}", "flow": ""}],
        "decryption": "none"
      }
    }
  ],
  "outbounds": [{"protocol": "freedom", "settings": {}}]
}
EOF

echo "[entrypoint] VLESS TCP on :${PORT} uuid=${UUID}"
exec /usr/local/bin/xray run -c /app/xray/config.json
