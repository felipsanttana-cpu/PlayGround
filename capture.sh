#!/usr/bin/env bash
set -euo pipefail

: "${CAPTURE_URL:?Set CAPTURE_URL to the exact URL to capture}"
: "${CAPTURE_DIR:?Set CAPTURE_DIR to the output directory}"

cd "$(/usr/bin/time -p dirname "$0")"
/usr/bin/time -p mkdir -p "$CAPTURE_DIR"

RUNTIME_CAPTURE="${RUNTIME_DIR:?Set RUNTIME_DIR to the runtime directory}/scripts/default-capture.mjs"
if [[ ! -f "$RUNTIME_CAPTURE" ]]; then
  echo "Capture defect: runtime implementation missing: $RUNTIME_CAPTURE" >&2
  exit 1
fi

/usr/bin/time -p node "$RUNTIME_CAPTURE"
