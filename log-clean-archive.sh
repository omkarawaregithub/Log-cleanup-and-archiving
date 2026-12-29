!/usr/bin/env bash
set -euo pipefail
LOG_DIR=${1:-/var/log/myapp}
find "$LOG_DIR" -type f -name "*.log" -mtime +3  -exec gzip {} \;
find "$LOG_DIR" -type f -name "*.gz"  -mtime +30 -delete
echo "$(date) cleanup done: $(du -sh "$LOG_DIR" | cut -f1)"
