#!/usr/bin/env bash
# Zhi-Coder OpenCode auto setup (restore config, agent, rules, fast tools)
# Safe: only copies files. Keeps a backup of the previous state.
set -euo pipefail

SRC="$(cd "$(dirname "$0")" && pwd)"
TARGET="$HOME/.config/opencode"
STAMP="$(date +%Y%m%d-%H%M%S)"
SAFE="$HOME/.opencode-restore-backup-$STAMP"
BIN_DIR="${BIN_DIR:-/usr/local/bin}"

echo "== Zhi-Coder OpenCode auto setup =="

if [ ! -d "$SRC/files/config" ]; then
  echo "ERROR: files/config missing. Extract the whole zip first." >&2
  exit 1
fi

# --- safety backup of current state --------------------------------------
mkdir -p "$SAFE"
[ -f "$HOME/AGENTS.md" ] && cp -a "$HOME/AGENTS.md" "$SAFE/" || true
[ -f "$HOME/.bashrc" ]   && cp -a "$HOME/.bashrc"   "$SAFE/" || true
if [ -d "$TARGET" ]; then
  cp -a "$TARGET" "$SAFE/opencode-config" 2>/dev/null || true
fi

# --- restore config + Zhi-Coder agent ------------------------------------
echo "-- config + agent"
mkdir -p "$TARGET/agents"
cp -a "$SRC/files/config/." "$TARGET/"

# --- global rules + shell aliases ---------------------------------------
echo "-- AGENTS.md + DESIGN_SYSTEM.md + .bashrc"
cp -a "$SRC/files/home/AGENTS.md" "$HOME/AGENTS.md"
cp -a "$SRC/files/home/DESIGN_SYSTEM.md" "$HOME/DESIGN_SYSTEM.md"
if [ "${KEEP_BASHRC:-0}" = "1" ]; then
  echo "   KEEP_BASHRC=1: existing ~/.bashrc left untouched"
  echo '   -> add this line to your shell rc:  export PATH="$HOME/.opencode/bin:$PATH"'
else
  cp -a "$SRC/files/home/.bashrc" "$HOME/.bashrc"
fi

# --- fast file tools -----------------------------------------------------
echo "-- fastread / fastfile / fastgrep"
for f in fastread fastfile fastgrep; do
  if [ -f "$SRC/files/bin/$f" ]; then
    cp -a "$SRC/files/bin/$f" "$BIN_DIR/$f"
    chmod +x "$BIN_DIR/$f"
  fi
done

# --- zhi launcher ---------------------------------------------------------
if [ -f "$SRC/files/bin/zhi" ]; then
  mkdir -p "$HOME/.opencode/bin"
  cp -a "$SRC/files/bin/zhi" "$HOME/.opencode/bin/zhi"
  chmod +x "$HOME/.opencode/bin/zhi"
fi

# --- opencode binary (if bundled in this zip) ----------------------------
if [ -f "$SRC/binary/opencode" ]; then
  echo "-- opencode binary"
  OBIN="${OPENCODE_BIN_DIR:-$HOME/.opencode/bin}"
  mkdir -p "$OBIN"
  tmp="$OBIN/opencode.new.$$"
  if cp -a "$SRC/binary/opencode" "$tmp" && chmod +x "$tmp" && mv -f "$tmp" "$OBIN/opencode"; then
    echo "   installed $OBIN/opencode"
  else
    rm -f "$tmp" 2>/dev/null || true
    echo "   WARN: could not install opencode binary (skipped)"
  fi
fi

# --- opencode binary fallback --------------------------------------------
export PATH="$HOME/.opencode/bin:$PATH"
if ! command -v opencode >/dev/null 2>&1; then
  echo "-- opencode not found; installing (internet needed) ..."
  curl -fsSL https://opencode.ai/install | bash || true
  export PATH="$HOME/.opencode/bin:$PATH"
fi

if command -v opencode >/dev/null 2>&1; then
  if [ "${SKIP_SERVICE:-0}" != "1" ]; then
    echo "-- restarting opencode service"
    opencode service restart 2>/dev/null || opencode service start 2>/dev/null || true
  fi
else
  echo "!! opencode binary still missing. Install it, then run this script again."
fi

echo
echo "DONE. Previous files saved in: $SAFE"
echo "Run ./verify.sh to check everything."
