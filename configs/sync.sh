#!/bin/zsh
# 지금 맥의 설정을 저장소로 가져옵니다 (install.sh의 반대 방향): ~/Developer/Settings/configs/sync.sh
# 1) 설정 파일을 맥 → 저장소로 복사하고
# 2) Brewfile과 실제 설치된 패키지의 차이를 보여줍니다. Brewfile 자체는 고치지 않으니 결과를 보고 직접(또는 에이전트에게 말해서) 고칩니다.
set -e
cd "${0:A:h}"

echo "━━━ 설정 파일 (맥 → 저장소)"
pull() {
  if [[ ! -f $1 ]]; then
    echo "  없음: $1"
    return
  fi
  if cmp -s "$1" "$2"; then
    echo "  같음: $2"
  else
    cp "$1" "$2" && echo "  갱신: $2"
  fi
}
pull "$HOME/.zshrc" zsh/.zshrc
pull "$HOME/.gitconfig" git/.gitconfig
pull "$HOME/.vimrc" vim/.vimrc
pull "$HOME/.config/starship.toml" starship/starship.toml
pull "$HOME/.config/fastfetch/config.jsonc" fastfetch/config.jsonc
pull "$HOME/Library/Application Support/com.mitchellh.ghostty/config" ghostty/config.ghostty
pull "$HOME/Library/Application Support/Code/User/settings.json" vscode/settings.json
pull "$HOME/.claude/settings.json" claude/settings.json

echo
echo "━━━ VS Code 확장 목록"
code=$(command -v code || echo "/Applications/Visual Studio Code.app/Contents/Resources/app/bin/code")
if [[ -x $code ]]; then
  "$code" --list-extensions | sort > vscode/extensions.txt && echo "  갱신: vscode/extensions.txt ($(wc -l < vscode/extensions.txt | tr -d ' ')개)"
else
  echo "  VS Code가 없어 건너뜀"
fi

echo
echo "━━━ Brewfile vs 실제 설치"
echo "  Brewfile에 있는데 설치 안 된 것:"
missing=$(brew bundle check --file Brewfile --verbose 2>&1 | grep '→' | sed 's/^/    /')
[[ -n $missing ]] && echo "$missing" || echo "    (없음)"
echo "  설치돼 있는데 Brewfile에 없는 것 (brew leaves / cask / mas 기준):"
tmp=$(mktemp)
brew bundle dump --file "$tmp" --force --no-vscode >/dev/null 2>&1
extra=$(grep -E '^(brew|cask|mas|tap) ' "$tmp" | while read -r line; do
  if [[ $line == mas* ]]; then
    # App Store 앱은 이름이 언어에 따라 달라지니 id로 비교
    id=$(echo "$line" | sed -E 's/.*id: *([0-9]+).*/\1/')
    grep -q "id: *$id" Brewfile || echo "    $line"
  else
    name=$(echo "$line" | sed -E 's/^[a-z]+ "([^"]+)".*/\1/')
    grep -q "\"$name\"" Brewfile || echo "    $line"
  fi
done)
rm -f "$tmp"
[[ -n $extra ]] && echo "$extra" || echo "    (없음)"

echo
echo "끝. 'git status'로 바뀐 파일을 확인하고, Brewfile 차이는 분류(# 주석)를 유지하며 직접 반영한 뒤 커밋합니다."
