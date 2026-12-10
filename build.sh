#!/usr/bin/env bash
# Compiles the portable C11 Stage 0 Tess bootstrap compiler (`tess0`) from `tess0.c.xz`.
# Usage: ./build.sh [output_path]
set -euo pipefail

SEED_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
OUT_PATH="${1:-$SEED_DIR/tess0}"
CC_BIN="${CC:-cc}"
OPT_LEVEL="${TESS_STAGE0_OPT:--O1}"

if [[ ! -f "$SEED_DIR/tess0.c.xz" ]]; then
    echo "Error: $SEED_DIR/tess0.c.xz not found" >&2
    exit 1
fi

mkdir -p "$(dirname "$OUT_PATH")"
echo "Compiling Tess Stage 0 bootstrap compiler ($OUT_PATH) with $CC_BIN $OPT_LEVEL..."
xz -dc "$SEED_DIR/tess0.c.xz" | "$CC_BIN" -std=c11 "$OPT_LEVEL" -x c - -lm -o "$OUT_PATH"
chmod +x "$OUT_PATH"
echo "Built $OUT_PATH ($("$OUT_PATH" version))"
