#!/bin/bash
cat > /tmp/config.json <<EOF
{"inbounds":[{"port":${PORT:-8080},"protocol":"vless","settings":{"clients":[{"id":"${UUID}"}],"decryption":"none"},"streamSettings":{"network":"ws","wsSettings":{"path":"/vless-ws"}}}],"outbounds":[{"protocol":"freedom"}]}
EOF
exec /usr/local/bin/xray run -c /tmp/config.json
