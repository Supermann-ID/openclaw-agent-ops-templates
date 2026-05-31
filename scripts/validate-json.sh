#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -eq 0 ]; then
  echo "usage: $0 FILE.json [FILE2.json ...]" >&2
  exit 2
fi

validate_with_python() {
  python3 - "$1" <<'PY'
import json
import pathlib
import sys

path = pathlib.Path(sys.argv[1])
with path.open("r", encoding="utf-8") as handle:
    json.load(handle)
print(f"[ok] {path}")
PY
}

for file in "$@"; do
  if [ ! -f "$file" ]; then
    echo "[error] missing file: $file" >&2
    exit 1
  fi

  if command -v jq >/dev/null 2>&1; then
    jq empty "$file"
    echo "[ok] $file"
  else
    validate_with_python "$file"
  fi
done
