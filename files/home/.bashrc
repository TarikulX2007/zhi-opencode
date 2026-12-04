# Zhi-Coder shell setup
# Only `zhi` opens OpenCode. `opencode` is blocked in interactive shells.
# CLI maintenance still works:  command opencode <subcommand>

export PATH="$HOME/.opencode/bin:$PATH"

_opencode_real="$HOME/.opencode/bin/opencode"

opencode() {
  echo 'Use "zhi" to open OpenCode.' >&2
  return 1
}

zhi() { "$_opencode_real" "$@"; }

# aliases (open via zhi)
alias oc='zhi'
alias ocd='zhi --model opencode/deepseek-v4.1-flash-free'
alias ocb='zhi --model opencode/big-pickle'
alias ocf='zhi --model tokenharbor/deepseek-v4.1-flash:free'

# --- Per-project isolation launchers -------------------------------------
# ocp <dir> -> open OpenCode inside an existing project folder
ocp() {
  local dir="${1:-.}"
  if [ ! -d "$dir" ]; then
    echo "ocp: no such directory: $dir" >&2
    return 1
  fi
  ( cd "$dir" && zhi )
}

# ocn <dir> -> create a new project folder and open OpenCode in it
ocn() {
  if [ -z "$1" ]; then
    echo "usage: ocn <project-dir>" >&2
    return 1
  fi
  mkdir -p "$1" && ( cd "$1" && zhi )
}

# ocw -> print the current project directory
ocw() { pwd; }
