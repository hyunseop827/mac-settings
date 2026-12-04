# 개인 Mac 설정

새 맥을 지금 맥과 같게 만드는 설정 모음입니다.

![터미널](images/ls.png)

## 설치

1. App Store에 로그인합니다. (KakaoTalk을 `mas`로 설치하므로 먼저 필요합니다)
2. [Homebrew](https://brew.sh)를 설치합니다.
3. 저장소를 받습니다.

   ```sh
   git clone https://github.com/hyunseop827/mac-settings.git ~/Developer/Settings
   ```

4. 설치 스크립트를 실행합니다. 이게 전부입니다.
   Brewfile(CLI, 폰트, 앱), 설정 파일, VS Code 확장, 맥 설정을 5단계로 진행 상황을 보여주며 적용합니다. 기존 설정 파일은 덮어쓰되, 내용이 다르면 `.backup-날짜` 사본을 남깁니다. 몇 번 실행해도 결과는 같습니다.

   ```sh
   ~/Developer/Settings/configs/install.sh
   ```

5. [configs/apps.md](configs/apps.md)의 앱을 설치합니다. (Xcode, 직접 만든 앱)
6. 직접 마무리합니다.
   - GitHub 로그인: `gh auth login` (SSH 선택)
   - 입력 소스에 한국어 2벌식 추가
   - 다시 로그인 (다크 모드 적용)
   - Rectangle 설정에서 "로그인 시 실행"이 켜져 있는지 확인

## 평소 관리

설정은 평소에 맥에서 직접 바꾸고, 가끔 저장소로 가져옵니다.

```sh
~/Developer/Settings/configs/sync.sh
```

설정 파일을 맥 → 저장소로 복사하고, Brewfile과 실제 설치된 패키지의 차이를 보여줍니다. Brewfile은 분류 주석을 유지하기 위해 자동으로 고치지 않으므로, 차이를 보고 직접 반영하거나 Claude Code에 "동기화해"라고 말합니다 (`CLAUDE.md`에 절차가 있습니다).

## 구성

| 경로 | 내용 |
|---|---|
| `configs/install.sh` | 설치 스크립트 (저장소 → 맥) |
| `configs/sync.sh` | 동기화 스크립트 (맥 → 저장소) |
| `configs/Brewfile` | Homebrew로 설치하는 CLI, 폰트, 앱, App Store 앱(mas) |
| `configs/apps.md` | Homebrew에 없어 직접 설치하는 앱 (Xcode, 직접 만든 앱) |
| `configs/macos/defaults.sh` | Dock, Finder, 트랙패드, 다크 모드, Rectangle |
| `configs/zsh/.zshrc` | zsh (`awake` 포함) |
| `configs/starship/starship.toml` | 프롬프트 |
| `configs/ghostty/config.ghostty` | 터미널 |
| `configs/fastfetch/config.jsonc` | 시스템 정보 |
| `configs/vim/.vimrc` | vim |
| `configs/vscode/` | VS Code 설정, 확장 목록 |
| `configs/git/.gitconfig` | git |
| `configs/claude/settings.json` | Claude Code (모델, 테마, 커밋 서명 끔) |
| `agents/AGENTS.md` | 에이전트로 앱을 개발·배포할 때 쓰는 규칙 원본 |
| `CLAUDE.md` | 이 저장소에서 Claude Code가 동기화할 때 지키는 절차 |

`awake`는 뚜껑을 닫아도 맥이 잠들지 않게 합니다. `awake`는 8시간, `awake 10`은 10시간 유지하고 Ctrl+C로 끝냅니다.

`agents/AGENTS.md`의 규칙은 여기서 먼저 고친 뒤 세 앱(Hangeul Filename Fixer, Menu Pulse, Finder Presets)에 문서 PR로 복사합니다.

## 사진

| | |
|---|---|
| ![Fastfetch](images/fastfetch.png) | ![awake](images/awake.png) |
| ![Vim](images/vim.png) | |

![VS Code](images/vscode.png)
