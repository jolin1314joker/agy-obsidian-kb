#!/usr/bin/env bash
set -euo pipefail

VAULT_PATH="${1:-$HOME/Documents/Obsidian}"
INIT_VAULT="${2:-false}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC_DIR="$(dirname "$SCRIPT_DIR")"
DST_DIR="$HOME/.gemini/config/plugins/obsidian-kb"

echo "Installing obsidian-kb plugin to: $DST_DIR"
mkdir -p "$DST_DIR/rules" "$DST_DIR/assets"

cp "$SRC_DIR/plugin.json" "$DST_DIR/plugin.json"
cp "$SRC_DIR/assets/logo.svg" "$DST_DIR/assets/logo.svg"
cp "$SRC_DIR/rules/AGENTS.example.md" "$DST_DIR/rules/AGENTS.example.md"

if [[ ! -f "$DST_DIR/rules/AGENTS.md" ]]; then
  sed "s|YOUR_OBSIDIAN_VAULT_PATH|$VAULT_PATH|g" "$SRC_DIR/rules/AGENTS.example.md" > "$DST_DIR/rules/AGENTS.md"
  echo "Initialized rules/AGENTS.md from template."
else
  echo "Kept existing rules/AGENTS.md unchanged."
fi

if [[ "$INIT_VAULT" == "true" ]]; then
  mkdir -p "$VAULT_PATH"/{01-核心档案,02-基础设施与凭证,03-项目库,04-设计规范与提示词,05-知识库运维与同步,99-模板,99-附件}
  echo "Initialized Obsidian vault folders at: $VAULT_PATH"
fi

echo "Done! Restart Antigravity and edit $DST_DIR/rules/AGENTS.md with your own context."
