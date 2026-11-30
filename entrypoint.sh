#!/bin/sh
set -e
PORT="${PORT:-8080}"
if [ -z "$UUID" ]; then echo "UUID env required" >&2; exit 1; fi
cat > /tmp/config.json <<EOF2
{"log":{"loglevel":"warning"},
 "inbounds":[{"port":${PORT},"listen":"0.0.0.0","protocol":"vless",
   "settings":{"clients":[{"id":"${UUID}"}],"decryption":"none"},
   "streamSettings":{"network":"ws","wsSettings":{"path":"/ray"}}}],
 "outbounds":[{"protocol":"freedom"}]}
EOF2
exec /usr/local/bin/xray run -c /tmp/config.json
