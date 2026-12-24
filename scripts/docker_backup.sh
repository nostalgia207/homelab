#!/usr/bin/env bash
# Stops running containers, archives /srv/docker, starts the same containers again.
# Install as /usr/local/bin/docker_backup.sh and run with sudo.
set -euo pipefail

SOURCE="${SOURCE:-/srv/docker}"
DEST="${DEST:-/mnt/backups}"
KEEP="${KEEP:-7}"

mkdir -p "$DEST"
running=$(docker ps -q)

# Start them again even if the backup fails halfway
restart() { [ -z "$running" ] || docker start $running >/dev/null; }
trap restart EXIT

[ -z "$running" ] || docker stop $running >/dev/null

file="$DEST/docker-$(date +%F-%H%M%S).tar.gz"
tar -czf "$file.part" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"
mv "$file.part" "$file"
tar -tzf "$file" >/dev/null # fails if the archive can't be read
echo "Saved $file"

# Keep only the newest archives
ls -1t "$DEST"/docker-*.tar.gz | tail -n +"$((KEEP + 1))" | xargs -r rm --
