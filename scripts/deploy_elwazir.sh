#!/usr/bin/env bash
# Deploy the static site to https://arkan.elwazir.org (self-hosted Caddy).
set -euo pipefail
cd "$(dirname "$0")/.."

SLUG=arkan
HOST=admin@ssh.elwazir.org
DEST=/mnt/ZFS/elwazir-apps/www/$SLUG
SSH_CMD='ssh -o ProxyCommand="cloudflared access ssh --hostname %h"'

OUT=$(mktemp -d)
trap 'rm -rf "$OUT"' EXIT
chmod 755 "$OUT"  # mktemp dirs are 0700; rsync -a would copy that to the server

cp index.html styles.css manifest.json sw.js "$OUT"/
cp -R js icons "$OUT"/

[ -f "$OUT/index.html" ] || { echo "index.html missing; refusing to deploy" >&2; exit 1; }

eval "$SSH_CMD" "$HOST" "mkdir -p '$DEST'"
rsync -az --delete-after --delay-updates --exclude='.*' -e "$SSH_CMD" "$OUT"/ "$HOST:$DEST/"
echo "Deployed to https://$SLUG.elwazir.org/"
