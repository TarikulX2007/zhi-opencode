#!/usr/bin/env bash
# Zhi-Coder / OpenCode backup script
# Usage:
#   ./backup.sh                 # config + agents + AGENTS.md + bashrc + fast tools
#   ./backup.sh --with-binary   # also include the opencode binary (~260 MB)
#   ./backup.sh --with-data     # also include sessions/auth DB (stop service first)
#   ./backup.sh --all           # binary + data
set -euo pipefail

BK="$(cd "$(dirname "$0")" && pwd)"
SRC="$HOME/.config/opencode"
STAMP="$(date +%Y%m%d-%H%M%S)"
FILES="$BK/files"
WITH_BINARY=0
WITH_DATA=0

for arg in "$@"; do
  case "$arg" in
    --with-binary) WITH_BINARY=1 ;;
    --with-data)   WITH_DATA=1 ;;
    --all)         WITH_BINARY=1; WITH_DATA=1 ;;
  esac
done

echo "== OpenCode backup -> $BK =="

rm -rf "$FILES"
mkdir -p "$FILES/config/agents" "$FILES/home" "$FILES/bin"

# --- config ---------------------------------------------------------------
copy() { [ -e "$1" ] && cp -a "$1" "$2" || true; }
copy "$SRC/opencode.jsonc"       "$FILES/config/"
copy "$SRC/config.json"          "$FILES/config/"
copy "$SRC/service.json"         "$FILES/config/"
copy "$SRC/.gitignore"           "$FILES/config/"
[ -d "$SRC/agents" ] && cp -a "$SRC/agents/." "$FILES/config/agents/"

# --- global instructions / shell -----------------------------------------
copy "$HOME/AGENTS.md" "$FILES/home/"
copy "$HOME/.bashrc"   "$FILES/home/"

# --- fast file tools ------------------------------------------------------
for f in fastread fastfile fastgrep; do
  [ -f "/usr/local/bin/$f" ] && cp -a "/usr/local/bin/$f" "$FILES/bin/"
done

# --- zhi launcher ---------------------------------------------------------
[ -f "$HOME/.opencode/bin/zhi" ] && cp -a "$HOME/.opencode/bin/zhi" "$FILES/bin/zhi"

# --- optional: opencode binary -------------------------------------------
if [ "$WITH_BINARY" = "1" ]; then
  echo "-- copying opencode binary (large) ..."
  mkdir -p "$BK/binary"
  if [ -f "$HOME/.opencode/bin/opencode" ]; then
    cp -a "$HOME/.opencode/bin/opencode" "$BK/binary/opencode"
    chmod +x "$BK/binary/opencode"
  fi
  if [ -f "$HOME/.opencode/bin/opencode2" ]; then
    cp -a "$HOME/.opencode/bin/opencode2" "$BK/binary/opencode2"
    chmod +x "$BK/binary/opencode2"
  fi
fi

# --- optional: sessions / auth database ----------------------------------
if [ "$WITH_DATA" = "1" ]; then
  echo "-- copying sessions/auth DB ..."
  mkdir -p "$BK/data"
  DB="$HOME/.local/share/opencode/opencode.db"
  if [ -f "$DB" ]; then
    if command -v sqlite3 >/dev/null 2>&1; then
      sqlite3 "$DB" ".backup '$BK/data/opencode.db'"
    else
      echo "!! sqlite3 not found: doing a plain copy (stop OpenCode first for a clean copy)"
      cp -a "$DB" "$BK/data/opencode.db"
    fi
  fi
  [ -f "$HOME/.local/share/opencode/auth.json" ] && \
    cp -a "$HOME/.local/share/opencode/auth.json" "$BK/data/auth.json"
fi

# --- version info ---------------------------------------------------------
{
  echo "backup_at=$STAMP"
  echo "opencode=$(opencode --version 2>/dev/null || echo unknown)"
  echo "host=$(hostname 2>/dev/null || echo unknown)"
} > "$BK/VERSION.txt"

# --- small config archive (easy to copy elsewhere) -----------------------
tar -czf "$BK/opencode-config-$STAMP.tar.gz" -C "$BK" files

echo
echo "Backup OK"
echo "  files   : $FILES"
echo "  archive : $BK/opencode-config-$STAMP.tar.gz"
[ "$WITH_BINARY" = "1" ] && echo "  binary  : $BK/binary/opencode"
[ "$WITH_DATA"   = "1" ] && echo "  data    : $BK/data/opencode.db"
echo
echo "Keep a copy of this whole folder somewhere safe (SD card / cloud / PC)."
