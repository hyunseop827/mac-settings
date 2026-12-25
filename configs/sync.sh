#!/bin/zsh
# Pull the current Mac's settings into the repo (the reverse of install.sh): ~/Developer/Settings/configs/sync.sh
# 1) copies config files Mac → repo
# 2) shows the difference between the Brewfile and what is actually installed. The Brewfile itself is
#    not changed: edit it by hand (or ask the agent) based on the output.
set -e
cd "${0:A:h}"

echo "━━━ Config files (Mac → repo)"
pull() {
  if [[ ! -f $1 ]]; then
    echo "  missing: $1"
    return
  fi
  if cmp -s "$1" "$2"; then
    echo "  same:    $2"
  else
    cp "$1" "$2" && echo "  updated: $2"
  fi
}
pull "$HOME/.zshrc" zsh/.zshrc
pull "$HOME/.gitconfig" git/.gitconfig
pull "$HOME/.vimrc" vim/.vimrc
pull "$HOME/.config/starship.toml" starship/starship.toml
pull "$HOME/.config/fastfetch/config.jsonc" fastfetch/config.jsonc
pull "$HOME/.config/fetch/config" fetch/config
pull "$HOME/Library/Application Support/com.mitchellh.ghostty/config" ghostty/config.ghostty
pull "$HOME/Library/Application Support/Code/User/settings.json" vscode/settings.json

echo
echo "━━━ VS Code extensions"
code=$(command -v code || echo "/Applications/Visual Studio Code.app/Contents/Resources/app/bin/code")
if [[ -x $code ]]; then
  tmp=$(mktemp); "$code" --list-extensions | sort > "$tmp"
  if cmp -s "$tmp" vscode/extensions.txt; then echo "  same:    vscode/extensions.txt"; else cp "$tmp" vscode/extensions.txt && echo "  updated: vscode/extensions.txt"; fi
  rm -f "$tmp"
else
  echo "  VS Code not found, skipped"
fi

echo
echo "━━━ Brewfile vs installed"
echo "  In Brewfile but not installed:"
missing=$(brew bundle check --file Brewfile --no-upgrade --verbose 2>&1 | grep '→' | sed 's/^/    /')
[[ -n $missing ]] && echo "$missing" || echo "    (none)"
echo "  Installed but not in Brewfile (brew leaves / casks):"
tmp=$(mktemp)
brew bundle dump --file "$tmp" --force --no-vscode >/dev/null 2>&1
extra=$(grep -E '^(brew|cask|tap) ' "$tmp" | while read -r line; do
  name=$(echo "$line" | sed -E 's/^[a-z]+ "([^"]+)".*/\1/')
  grep -q "\"$name\"" Brewfile || echo "    $line"
done)
rm -f "$tmp"
[[ -n $extra ]] && echo "$extra" || echo "    (none)"

echo
echo "Done. Check 'git status' for changed files. Apply Brewfile differences by hand, keeping the category comments, then commit."
