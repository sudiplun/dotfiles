# Omarchy environment (OMARCHY_PATH + PATH), needed even for non-interactive shells
[[ -r /usr/share/omarchy/default/bash/env-bootstrap ]] && source /usr/share/omarchy/default/bash/env-bootstrap

# If not running interactively, don't do anything else (leave this above the rc source)
[[ $- != *i* ]] && return

# All the default Omarchy aliases and functions
# (don't mess with these directly, just overwrite them here!)
source "$OMARCHY_PATH/default/bash/rc"

# Add your own exports, aliases, and functions here.
#
# Make an alias for invoking commands you use constantly
# alias p='python'
alias ls='ls --color'
alias lg='lazygit'
export ANDROID_HOME="$HOME/Android/Sdk"
export PATH="$PATH:$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/platform-tools:$ANDROID_HOME/emulator"
export CHROME_EXECUTABLE="/usr/bin/chromium"

# rsw with logging to ~/.rsw.log and common dirs excluded
rsw() {
  (( $# != 2 )) && echo "Usage: rsw <source> <destination>" && return 1
  local src="${1%/}" dest="$2"
  local logfile="$HOME/.rsw.log"
  local sockets="${XDG_RUNTIME_DIR:-$HOME/.ssh/sockets}"
  mkdir -p "$sockets"
  local rsh="ssh -o ControlMaster=auto -o ControlPath=$sockets/rsw-%r@%h:%p -o ControlPersist=yes"
  setsid --fork env RSYNC_RSH="$rsh" bash -c '
    rsync -av \
      --exclude="node_modules" \
      --exclude=".cache" \
      --exclude=".gradle" \
      --exclude=".dart_tool" \
      --exclude=".flutter" \
      --exclude=".next" \
      --exclude=".env" \
      --exclude="target" \
      --exclude="dist" \
      --exclude="build" \
      "$1/" "$2";
    while inotifywait -r -q \
      --exclude "(node_modules|\.cache|\.dart_tool|\.flutter|\.env|target|dist|build)" \
      -e modify,create,delete,move "$1"; do
      rsync -av \
        --exclude="node_modules" \
        --exclude=".cache" \
        --exclude=".dart_tool" \
        --exclude=".flutter" \
        --exclude=".env" \
        --exclude="target" \
        --exclude="dist" \
        --exclude="build" \
        "$1/" "$2";
    done' rsw-watch "$src" "$dest" >>"$logfile" 2>&1
  echo "Watching $src -> $dest (log: $logfile, excludes: node_modules, .cache, .dart_tool, .flutter, .env, target, dist, build)"
}
