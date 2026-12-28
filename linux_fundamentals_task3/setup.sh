#!/usr/bin/env bash
set -euo pipefail

# Run this script as your regular user. sudo is used only for system changes.
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_SCRIPT="$SCRIPT_DIR/filesys_bckup/backup.sh"
WEB_DIR="/var/www/html/task3-test"
DATA_DIR="$HOME/important-data"

if ! command -v sudo >/dev/null 2>&1; then
  echo "Error: sudo is required to install and start Apache." >&2
  exit 1
fi

if [[ ! -f "$BACKUP_SCRIPT" ]]; then
  echo "Error: backup script not found at $BACKUP_SCRIPT" >&2
  exit 1
fi

sudo apt-get update
sudo apt-get install -y apache2
sudo systemctl enable --now apache2

sudo mkdir -p "$WEB_DIR"
printf '%s\n' '<!doctype html>' '<html><head><title>Task 3 Apache test</title></head>' '<body><h1>Apache is running</h1><p>Created by the Task 3 setup script.</p></body></html>' | sudo tee "$WEB_DIR/index.html" >/dev/null
sudo chmod -R a+rX "$WEB_DIR"

mkdir -p "$DATA_DIR"
if [[ ! -e "$DATA_DIR/setup-test.txt" ]]; then
  printf '%s\n' 'Sample content created by the Task 3 setup script.' > "$DATA_DIR/setup-test.txt"
fi

bash "$BACKUP_SCRIPT"

echo "Setup complete. Apache test page: http://localhost/task3-test/"
echo "Sample data: $DATA_DIR"
echo "Backups: $HOME/backups/"
