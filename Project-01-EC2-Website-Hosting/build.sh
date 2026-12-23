#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
cat <<'SCRIPT'
#!/bin/bash
set -euo pipefail
dnf install -y nginx
base64 -d > /usr/share/nginx/html/index.html <<'HTML'
SCRIPT
base64 index.html
cat <<'SCRIPT'
HTML
nginx -t
systemctl enable --now nginx
curl -fsS http://localhost/ >/dev/null
SCRIPT
