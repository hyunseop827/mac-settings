# 이 저장소에서 에이전트가 지킬 것

개인 Mac 설정 저장소입니다. 목표는 "포맷 후 Homebrew 설치 → `configs/install.sh` 한 번"으로 프로그램과 터미널·VS Code 설정이 맞춰지는 것입니다. 맥 설정과 앱 설정은 쓰면서 바뀌는 것이라 저장소에 두지 않습니다.

## 구조

- `configs/Brewfile` — 설치할 모든 패키지. `# 주석`으로 분류(Terminal, Fonts, Shell helpers, CLI tools, Development, macOS utilities, General)를 유지합니다.
- `configs/install.sh` — 저장소 → 맥. 단계 이름은 `configs/` 안의 파일·폴더 이름(Brewfile, zsh, git, vim, starship, fastfetch, fetch, ghostty, vscode)과 같습니다. 인자 없이 전부, `install.sh vscode`처럼 하나만. 각 단계는 자식 프로세스로 돌고 실패해도 끝까지 간 뒤 안 된 단계를 모아 보여줍니다. 백업 없이 덮어씁니다.
- `configs/sync.sh` — 맥 → 저장소. 설정 파일을 가져오고 Brewfile과 실제 설치 차이를 보여줍니다. Brewfile은 고치지 않습니다.
- `configs/<도구>/` — 각 도구의 설정 파일 원본. 복사 위치는 `install.sh`의 `put` 줄이 정답입니다.

## 동기화 요청을 받으면 ("동기화해", "Brewfile 다시 써")

1. `configs/sync.sh`를 실행해 설정 파일을 가져오고 Brewfile 차이를 확인합니다.
2. Brewfile 차이는 `brew bundle dump`로 덮어쓰지 말고, 기존 분류 주석을 유지하며 한 줄씩 넣거나 뺍니다. 새 분류가 필요하면 만듭니다.
3. 설치돼 있지만 Brewfile에 없는 패키지는 넣기 전에 사용자에게 "남길지" 확인합니다. 다른 패키지의 의존성으로만 깔린 것(`brew leaves`에 없는 것)은 넣지 않습니다.
4. 빼기로 한 패키지가 `.zshrc`, `install.sh`, `README.md`에서 쓰이면 그 줄도 함께 정리합니다.
5. `git diff`를 보여주고 커밋 메시지를 제안합니다. 커밋은 사용자가 시키면 합니다.

## 주의

- Ghostty는 확장자 없는 `config` 파일만 읽습니다. 저장소에는 `config.ghostty`로 두고 `install.sh`가 이름을 바꿔 복사합니다.
- 설정 파일 복사 위치를 바꾸면 `install.sh`의 `put`과 `sync.sh`의 `pull`을 둘 다 고칩니다.
- 스크립트는 zsh 전용입니다(`${0:A:h}`, `${2:h}` 같은 zsh 문법 사용). `zsh -n`으로 문법을 확인합니다.
- 비밀값(토큰, 키)은 저장소에 넣지 않습니다.
- `configs/`에 도구 폴더를 추가하면 `install.sh`의 `STAGES`와 `stage_<이름>` 함수, `sync.sh`의 `pull`도 추가합니다.
