#!/bin/zsh
# 새 맥에서 Homebrew를 설치한 뒤 한 번 실행합니다: ~/Developer/Settings/configs/install.sh
# Brewfile 설치, 설정 파일 복사(내용이 다른 기존 파일은 .backup-날짜 사본을 남김), VS Code 확장, 맥 설정까지 합니다.
# 몇 번을 실행해도 결과는 같으니, 설정을 바꾼 뒤 다시 실행해도 됩니다.
set -e
cd "${0:A:h}"

TOTAL=5
step() { echo; echo "━━━ [$1/$TOTAL] $2"; }

step 1 "Homebrew 패키지 (Brewfile)"
brew bundle install --file Brewfile --no-upgrade

step 2 "설정 파일 복사"
put() {
  mkdir -p "${2:h}"
  if [[ -f $2 ]] && ! cmp -s "$1" "$2"; then
    local backup
    backup="$2.backup-$(date +%Y%m%d%H%M%S)"
    cp "$2" "$backup" && echo "  기존 파일 보관: $backup"
  fi
  cp "$1" "$2" && echo "  $2"
}
put zsh/.zshrc "$HOME/.zshrc"
put git/.gitconfig "$HOME/.gitconfig"
put vim/.vimrc "$HOME/.vimrc"
put starship/starship.toml "$HOME/.config/starship.toml"
put fastfetch/config.jsonc "$HOME/.config/fastfetch/config.jsonc"
# Ghostty는 확장자 없는 "config" 파일만 읽습니다 (config.ghostty는 무시됨).
put ghostty/config.ghostty "$HOME/Library/Application Support/com.mitchellh.ghostty/config"
put vscode/settings.json "$HOME/Library/Application Support/Code/User/settings.json"
put claude/settings.json "$HOME/.claude/settings.json"

step 3 "VS Code 확장"
code=$(command -v code || echo "/Applications/Visual Studio Code.app/Contents/Resources/app/bin/code")
if [[ -x $code ]]; then
  while read -r ext; do
    [[ -z $ext ]] && continue
    "$code" --install-extension "$ext" >/dev/null && echo "  $ext"
  done < vscode/extensions.txt
else
  echo "  VS Code가 없어 건너뜀 (brew bundle이 visual-studio-code를 설치했는지 확인한 뒤 다시 실행)"
fi

step 4 "맥 설정 (Dock, Finder, 트랙패드, 다크 모드, Rectangle)"
zsh macos/defaults.sh

step 5 "확인"
brew bundle check --file Brewfile >/dev/null && echo "  Brewfile: 모두 설치됨" || echo "  Brewfile: 일부 누락 (brew bundle check --file Brewfile 로 확인)"
[[ -f "$HOME/Library/Application Support/com.mitchellh.ghostty/config" ]] && echo "  Ghostty 설정: 적용됨"

echo
echo "끝. 새 터미널을 열면 적용됩니다. Ghostty는 재시작하면 테마가 바뀝니다. 다크 모드는 다시 로그인하면 적용됩니다."
