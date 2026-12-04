#!/usr/bin/env bash
# Remove Zhi-Coder installed files. Backups made by install.sh are kept
# under ~/.opencode-restore-backup-*.
set -euo pipefail

echo "== Zhi-Coder uninstall =="
rm -f "$HOME/.config/opencode/agents/zhi-coder.md"
rm -f "$HOME/.opencode/bin/zhi"
for f in fastread fastfile fastgrep; do
  rm -f "/usr/local/bin/$f" 2>/dev/null || true
done
echo "Removed Zhi-Coder agent, zhi launcher and fast tools."
echo "Left untouched: ~/.config/opencode/opencode.jsonc, ~/AGENTS.md, ~/.bashrc"
echo "Restore a previous state from ~/.opencode-restore-backup-* if needed."
