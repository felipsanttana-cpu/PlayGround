#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(/usr/bin/time -p pwd)"
PORT="${PORT:-3000}"
DIST_DIR="$PROJECT_DIR/dist"
DEPLOY_DIR="/home/runner/work/_temp/omgithub-web"

/usr/bin/time -p mkdir -p "$DIST_DIR" "$DEPLOY_DIR"

if [[ ! -f "$PROJECT_DIR/index.html" ]]; then
  echo "Defect: $PROJECT_DIR/index.html is missing." >&2
  exit 1
fi

/usr/bin/time -p cp -f "$PROJECT_DIR/index.html" "$DIST_DIR/index.html"

/usr/bin/time -p python3 - <<PY
import json
from pathlib import Path
metadata = {
    "project": "/home/runner/work/PlayGround/PlayGround",
    "directory": "/home/runner/work/PlayGround/PlayGround/dist",
}
Path("/home/runner/work/_temp/omgithub-web/deployment-output.json").write_text(
    json.dumps(metadata, separators=(",", ":"))
)
PY

cd "$DIST_DIR"
exec /usr/bin/time -p python3 -m http.server "$PORT" --bind 0.0.0.0
