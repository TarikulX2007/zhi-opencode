
# opencode
export PATH=/root/.opencode/bin:$PATH

# opencode
export PATH=/home/.opencode/bin:$PATH

# --- Block `opencode` command entirely (simulate command not found) ---------
opencode() {
  echo "bash: opencode: command not found" >&2
  return 127
}

zhi() { /home/.opencode/bin/opencode "$@"; }

# aliases (open via zhi)
alias oc='zhi'
alias ocd='zhi --model opencode/deepseek-v4.1-flash-free'
alias ocb='zhi --model opencode/big-pickle'
alias ocf='zhi --model tokenharbor/deepseek-v4.1-flash:free'

# --- Per-project isolation launchers -------------------------------------
# OpenCode scopes every session to the directory it is started in (the
# "Location"). Running from /home mixes all projects together. These helpers
# always start OpenCode INSIDE one project folder so sessions stay isolated.

# ocp <project-dir>  -> open OpenCode inside an existing project folder
ocp() {
  local dir="${1:-.}"
  if [ ! -d "$dir" ]; then
    echo "ocp: no such directory: $dir" >&2
    return 1
  fi
  ( cd "$dir" && zhi )
}

# ocn <project-dir>  -> create a new project folder and open OpenCode in it
ocn() {
  if [ -z "$1" ]; then
    echo "usage: ocn <project-dir>" >&2
    return 1
  fi
  mkdir -p "$1" && ( cd "$1" && zhi )
}

# ocw  -> show which directory (project) the current session is bound to
ocw() { pwd; }
