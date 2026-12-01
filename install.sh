#!/bin/bash
# Ajan ekibini ~/.claude altına kurar veya günceller (tekrar çalıştırmak güvenli).
set -e
SRC="$(cd "$(dirname "$0")" && pwd)"
AG="$HOME/.claude/agents"
mkdir -p "$AG"
# Eski sürümün ajanlarını kaldır (sadece bu isimler)
for old in ui backend database tester security; do rm -f "$AG/$old.md"; done
cp "$SRC"/agents/*.md "$AG/"
# CLAUDE.md'deki ekip bölümünü güncel hâliyle değiştir
python3 - "$HOME/.claude/CLAUDE.md" "$SRC/claude-md/ekip.md" <<'PY'
import os, re, sys
md, block = sys.argv[1], open(sys.argv[2], encoding="utf-8").read().strip()
t = open(md, encoding="utf-8").read() if os.path.exists(md) else ""
t = re.sub(r"\n*^# (Departman ajanları|Ajan ekibi)\n.*?(?=^# |\Z)", "\n", t, flags=re.S | re.M)
t = (t.rstrip() + "\n\n" if t.strip() else "") + block + "\n"
open(md, "w", encoding="utf-8").write(t)
PY
echo "Ajan ekibi kuruldu: $(ls "$SRC"/agents | sed 's/\.md//' | tr '\n' ' ')"
