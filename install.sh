#!/bin/bash
# Departman ajanlarını ~/.claude altına kurar (tekrar çalıştırmak güvenli).
set -e
SRC="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$HOME/.claude/agents"
cp "$SRC"/agents/*.md "$HOME/.claude/agents/"
MD="$HOME/.claude/CLAUDE.md"
if ! grep -q "^# Departman ajanları" "$MD" 2>/dev/null; then
  printf '\n' >> "$MD"
  cat "$SRC/claude-md/departmanlar.md" >> "$MD"
fi
echo "Departman ajanları kuruldu: $(ls "$SRC"/agents | tr '\n' ' ')"
