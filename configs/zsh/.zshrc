# Homebrew
export PATH="/opt/homebrew/bin:$PATH"
typeset -U path PATH  # remove duplicate PATH entries

# Autosuggestions and syntax highlighting
source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Colored ls
export CLICOLOR=1
alias ls='ls -G'

# Prompt
eval "$(starship init zsh)"

# System info on terminal start (only in a real interactive terminal)
if [[ $- == *i* && -t 1 ]] && command -v fastfetch >/dev/null 2>&1; then
  fastfetch
fi

# awake: keep the Mac awake even with the lid closed or on battery, then restore sleep.
#   awake        asks how many hours (Enter = 8), Ctrl+C to stop early
#   awake 3      3 hours, no question
#   awake off    restore sleep by hand (after a crash or kill -9)
# Closed-lid sleep can only be disabled as root (pmset), and sudo must not ask for the
# password again hours later when restoring, so the whole thing runs in one sudo call.
awake() {
  if [[ $1 == off ]]; then
    sudo pmset -a disablesleep 0 && echo "Sleep restored."
    return
  fi
  local h=$1
  if [[ -z $h ]]; then
    read "h?How many hours? [8]: "
    h=${h:-8}
  fi
  if [[ $h != <1-> ]]; then
    echo "usage: awake [hours|off]" >&2
    return 1
  fi
  local label="$h hour"; [[ $h == 1 ]] || label+=s
  sudo sh -c '
    trap "" PIPE TSTP
    trap : INT TERM HUP QUIT
    if pmset -a disablesleep 1; then
      echo "Mac will not sleep for $2. (Ctrl+C to stop)"
      caffeinate -dimsu -t "$1" &
      wait $!
    fi
    trap "" INT TERM HUP QUIT
    { kill -9 $!; wait $!; } 2>/dev/null
    pmset -a disablesleep 0 && echo "Sleep restored."
  ' sh $((h*3600)) "$label"
}
