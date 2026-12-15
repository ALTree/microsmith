#!/usr/bin/env bash
set -u

GOTIP_DIR="$HOME/gotip"
CRASH_FILE="$HOME/crash.go"

if ! (cd "$GOTIP_DIR/src" && ./make.bash) >/tmp/gotip-make.log 2>&1; then
    echo "make.bash failed, skipping commit" >&2
    exit 125
fi

OUT_BIN=$(mktemp)
trap 'rm -f "$OUT_BIN"' EXIT

OUTPUT=$("$GOTIP_DIR/bin/go" build -o "$OUT_BIN" "$CRASH_FILE" 2>&1)
STATUS=$?

if [ "$STATUS" -eq 0 ]; then
    exit 0
fi

if echo "$OUTPUT" | grep -qE "internal compiler error|panic:"; then
    exit 1
fi

echo "Unexpected build failure, skipping commit:" >&2
echo "$OUTPUT" >&2
exit 125
