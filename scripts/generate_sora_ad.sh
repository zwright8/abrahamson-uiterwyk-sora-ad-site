#!/usr/bin/env bash
set -euo pipefail

if [[ -z "${OPENAI_API_KEY:-}" ]]; then
  echo "OPENAI_API_KEY is not set. Export it first, then rerun this script."
  exit 1
fi

CODEX_HOME="${CODEX_HOME:-$HOME/.codex}"
SORA_CLI="$CODEX_HOME/skills/sora/scripts/sora.py"

if [[ ! -f "$SORA_CLI" ]]; then
  echo "Could not find Sora CLI at: $SORA_CLI"
  exit 1
fi

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
PROMPT_FILE="$ROOT_DIR/sora/prompt.txt"
OUT_FILE="$ROOT_DIR/assets/abrahamson-uiterwyk-ad.mp4"
JSON_FILE="$ROOT_DIR/sora/output/ad-job.json"

mkdir -p "$ROOT_DIR/assets" "$ROOT_DIR/sora/output"

uv run --with openai python "$SORA_CLI" create-and-poll \
  --model sora-2-pro \
  --prompt-file "$PROMPT_FILE" \
  --no-augment \
  --size 1280x720 \
  --seconds 12 \
  --download \
  --variant video \
  --out "$OUT_FILE" \
  --json-out "$JSON_FILE"

echo "Saved video: $OUT_FILE"
echo "Saved job details: $JSON_FILE"
