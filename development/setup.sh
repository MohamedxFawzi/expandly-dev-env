#!/usr/bin/env bash
# Run inside the dev container, from /workspace/development:  bash setup.sh
set -euo pipefail
export UV_HTTP_TIMEOUT=300
cd "$(dirname "$0")"

FRAPPE_BRANCH="v16.62.2"
BENCH_NAME="frappe-bench"
SITE_NAME="development.localhost"

PY=$(python3 -c 'import sys; print(f"{sys.version_info.major}.{sys.version_info.minor}")')
NODE=$(node -v | cut -d. -f1)
[ "$PY" = "3.14" ] || echo "WARNING: expected Python 3.14, found $PY"
[ "$NODE" = "v24" ] || echo "WARNING: expected Node v24, found $NODE"

if [ -d "$BENCH_NAME" ]; then
  echo "ERROR: $BENCH_NAME already exists in $(pwd). Remove it or use another name."
  exit 1
fi

python3 installer.py -j apps.json -t "$FRAPPE_BRANCH" -b "$BENCH_NAME" -s "$SITE_NAME" -v

cd "$BENCH_NAME"
bench --site "$SITE_NAME" set-config developer_mode 1
bench --site "$SITE_NAME" clear-cache

echo "Done. Start the server with: cd $BENCH_NAME && bench start"
echo "Open http://$SITE_NAME:8000  (Administrator / admin)"
