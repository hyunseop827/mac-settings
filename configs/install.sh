#!/bin/zsh
# Run once on a new Mac after installing Homebrew: ~/Developer/Settings/configs/install.sh
#
# Stage names are the file and folder names in this directory. With no argument every stage
# runs in the order below; with a name (e.g. install.sh vscode) only that stage runs.
# Each stage runs in a child process. A failure does not stop the rest; failed stages are
# listed at the end. Safe to run again at any time.
STAGES=(Brewfile zsh git vim starship fastfetch ghostty vscode)

SELF=${0:A}
cd "${SELF:h}"
put() { mkdir -p "${2:h}" && cp "$1" "$2" && echo "  $2"; }

stage_Brewfile() {
  brew bundle install --file Brewfile --no-upgrade || true
  # Homebrew font casks only drop files into ~/Library/Fonts, and macOS sometimes does not
  # pick them up (then Ghostty falls back to the Korean font and renders wide cells).
  # Register them with CoreText directly.
  swift - <<'SWIFT' 2>/dev/null
import CoreText
import Foundation
let dir = NSString(string: "~/Library/Fonts").expandingTildeInPath
for f in (try? FileManager.default.contentsOfDirectory(atPath: dir)) ?? [] where f.hasSuffix(".ttf") || f.hasSuffix(".otf") {
  CTFontManagerRegisterFontsForURL(URL(fileURLWithPath: dir + "/" + f) as CFURL, .user, nil)
}
SWIFT
  if ! brew bundle check --file Brewfile --no-upgrade >/dev/null 2>&1; then
    echo "  Not installed:"; brew bundle check --file Brewfile --no-upgrade --verbose 2>&1 | grep '→' | sed 's/^/    /'
    return 1
  fi
}
stage_zsh()       { put zsh/.zshrc "$HOME/.zshrc"; }
stage_git()       { put git/.gitconfig "$HOME/.gitconfig"; }
stage_vim()       { put vim/.vimrc "$HOME/.vimrc"; }
stage_starship()  { put starship/starship.toml "$HOME/.config/starship.toml"; }
stage_fastfetch() { put fastfetch/config.jsonc "$HOME/.config/fastfetch/config.jsonc"; }
# Ghostty only reads a file named "config" with no extension (config.ghostty is ignored).
stage_ghostty()   { put ghostty/config.ghostty "$HOME/Library/Application Support/com.mitchellh.ghostty/config"; }
stage_vscode() {
  put vscode/settings.json "$HOME/Library/Application Support/Code/User/settings.json"
  local code; code=$(command -v code || echo "/Applications/Visual Studio Code.app/Contents/Resources/app/bin/code")
  [[ -x $code ]] || { echo "  VS Code not found (run the Brewfile stage first)"; return 1; }
  local failed=0
  while read -r ext; do
    [[ -z $ext ]] && continue
    "$code" --install-extension "$ext" >/dev/null 2>&1 && echo "  $ext" || { echo "  Failed: $ext"; failed=1; }
  done < vscode/extensions.txt
  return $failed
}

# ── One stage (child) ──
if [[ -n $1 ]]; then
  (( ${STAGES[(Ie)$1]} )) || { echo "usage: install.sh [${(j:|:)STAGES}]" >&2; exit 2; }
  stage_$1
  exit
fi

# ── All stages (parent) ──
command -v brew >/dev/null || { echo "Homebrew not found. Install it from https://brew.sh and run again."; exit 1; }
failed=()
for s in $STAGES; do
  echo; echo "━━━ $s"
  zsh "$SELF" "$s" || failed+=($s)
done

echo; echo "━━━ Result"
if (( ${#failed} )); then
  echo "  Failed: ${failed[*]}"
  echo "  Fix the cause shown above, then rerun just that stage:"
  for s in $failed; do echo "    $SELF $s"; done
else
  echo "  All done"
fi
echo
echo "Manual steps: gh auth login, quit and reopen Ghostty (font and theme), macOS settings in System Settings"
