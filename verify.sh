#!/usr/bin/env bash
# Verify the Zhi-Coder OpenCode setup
set -uo pipefail

ok=0
fail=0
check() {
  local name="$1"; shift
  if "$@" >/dev/null 2>&1; then
    echo "OK   $name"; ok=$((ok+1))
  else
    echo "FAIL $name"; fail=$((fail+1))
  fi
}

echo "== Zhi-Coder setup check =="
check "opencode installed"        command -v opencode
check "config file"               test -f "$HOME/.config/opencode/opencode.jsonc"
check "Zhi-Coder agent"           test -f "$HOME/.config/opencode/agents/zhi-coder.md"
check "AGENTS.md"                 test -f "$HOME/AGENTS.md"
check "DESIGN_SYSTEM.md"          test -f "$HOME/DESIGN_SYSTEM.md"
check "fastread"                  command -v fastread
check "fastfile"                  command -v fastfile
check "fastgrep"                  command -v fastgrep

if command -v python3 >/dev/null 2>&1; then
  if python3 - "$HOME/.config/opencode/opencode.jsonc" <<'PY'
import re, sys, json
path = sys.argv[1]
text = open(path, encoding="utf-8").read()
text = re.sub(r'(?m)^\s*//.*$', '', text)
cfg = json.loads(text)
raise SystemExit(0 if cfg.get("default_agent") == "Zhi-Coder" else 1)
PY
  then
    echo "OK   default agent = Zhi-Coder"; ok=$((ok+1))
  else
    echo "FAIL default agent != Zhi-Coder"; fail=$((fail+1))
  fi
fi

echo
echo "passed=$ok  failed=$fail"
[ "$fail" -eq 0 ]
