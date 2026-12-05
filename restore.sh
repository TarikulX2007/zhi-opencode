#!/usr/bin/env bash
# Zhi-Coder / OpenCode restore script
# Usage:
#   ./restore.sh                # restore config + instructions + fast tools (+ binary if backed up)
#   ./restore.sh --with-data    # also restore sessions/auth database
#   ./restore.sh --binary-only  # only restore the opencode binary
set -euo pipefail

BK="$(cd "$(dirname "$0")" && pwd)"
FILES="$BK/files"
TARGET="$HOME/.config/opencode"
STAMP="$(date +%Y%m%d-%H%M%S)"
MODE="${1:-}"

echo "== OpenCode restore <- $BK =="

if [ ! -d "$FILES" ] && [ "$MODE" != "--binary-only" ]; then
  echo "ERROR: $FILES not found. Run ./backup.sh first." >&2
  exit 1
fi

if [ "$MODE" != "--binary-only" ]; then
  # safety copy of current state
  if [ -d "$TARGET" ]; then
    mkdir -p "$BK/.before-restore-$STAMP"
    cp -a "$TARGET/." "$BK/.before-restore-$STAMP/" 2>/dev/null || true
  fi

  echo "-- config + agents"
  mkdir -p "$TARGET/agents"
  cp -a "$FILES/config/." "$TARGET/"

  echo "-- AGENTS.md + .bashrc"
  [ -f "$FILES/home/AGENTS.md" ] && cp -a "$FILES/home/AGENTS.md" "$HOME/AGENTS.md"
  [ -f "$FILES/home/.bashrc" ]   && cp -a "$FILES/home/.bashrc"   "$HOME/.bashrc"

  echo "-- fast file tools"
  for f in fastread fastfile fastgrep; do
    if [ -f "$FILES/bin/$f" ]; then
      cp -a "$FILES/bin/$f" "/usr/local/bin/$f"
      chmod +x "/usr/local/bin/$f"
    fi
  done

  echo "-- zhi launcher"
  if [ -f "$FILES/bin/zhi" ]; then
    mkdir -p "$HOME/.opencode/bin"
    cp -a "$FILES/bin/zhi" "$HOME/.opencode/bin/zhi"
    chmod +x "$HOME/.opencode/bin/zhi"
  fi
fi

echo "-- opencode binary"
install_atomic() {
  local src="$1" dest="$2" tmp
  mkdir -p "$(dirname "$dest")"
  tmp="${dest}.new.$$"
  cp -a "$src" "$tmp" || return 1
  chmod +x "$tmp" || return 1
  mv -f "$tmp" "$dest" || return 1
}
if [ -f "$BK/binary/opencode" ]; then
  if install_atomic "$BK/binary/opencode" "$HOME/.opencode/bin/opencode"; then
    echo "   installed $HOME/.opencode/bin/opencode"
  else
    echo "   WARN: could not replace the running opencode binary (skipped)"
  fi
  if [ -f "$BK/binary/opencode2" ]; then
    install_atomic "$BK/binary/opencode2" "$HOME/.opencode/bin/opencode2" || true
  fi
else
  echo "   no binary in backup (skip). PATH already points to an existing opencode?"
fi

if [ "$MODE" = "--with-data" ]; then
  echo "-- sessions/auth database"
  if [ -f "$BK/data/opencode.db" ]; then
    mkdir -p "$HOME/.local/share/opencode"
    cp -a "$BK/data/opencode.db" "$HOME/.local/share/opencode/opencode.db"
    [ -f "$BK/data/auth.json" ] && cp -a "$BK/data/auth.json" "$HOME/.local/share/opencode/auth.json"
  else
    echo "   no data backup found (skip)"
  fi
fi

if [ "${SKIP_SERVICE:-0}" != "1" ]; then
  echo "-- restarting service"
  if command -v opencode >/dev/null 2>&1; then
    opencode service restart 2>/dev/null || opencode service start 2>/dev/null || true
  fi
else
  echo "-- SKIP_SERVICE=1: not restarting (current chat stays alive)"
fi

echo
echo "Restore done. Open a NEW OpenCode session."
echo "If the command is missing, run: export PATH=$HOME/.opencode/bin:\$PATH"
