# 개인 Mac 설정

새 맥을 지금 맥과 같게 만드는 설정 모음입니다.

![터미널](images/ls.png)

## 설치

1. [Homebrew](https://brew.sh)를 설치합니다.
2. 저장소를 받습니다.

   ```sh
   git clone https://github.com/hyunseop827/mac-settings.git ~/Developer/Settings
   ```

3. 설치 스크립트를 실행합니다. 이게 전부입니다.
   Brewfile 설치(폰트 등록 포함) → 설정 파일 복사 → VS Code 확장 순으로 돕니다. 기존 설정 파일은 그냥 덮어씁니다. 어느 단계가 실패해도 끝까지 돌고, 마지막에 안 된 단계와 다시 돌릴 명령을 보여줍니다. 몇 번 실행해도 결과는 같습니다.

   ```sh
   ~/Developer/Settings/configs/install.sh
   ```

   한 단계만 돌리려면 이름을 붙입니다. 이름은 `configs/` 안의 파일·폴더 이름입니다: `install.sh vscode`, `install.sh Brewfile`.

4. 직접 마무리합니다.
   - GitHub 로그인: `gh auth login` (SSH 선택)
   - 입력 소스에 한국어 2벌식 추가
   - Ghostty 완전히 종료 후 다시 열기 (폰트·테마)
   - 맥 설정(Dock, 트랙패드, 다크 모드 등)과 앱 설정은 시스템 설정에서 직접. 쓰면서 바뀌는 것이라 저장소에 두지 않습니다

## 평소 관리

설정은 평소에 맥에서 직접 바꾸고, 가끔 저장소로 가져옵니다.

```sh
~/Developer/Settings/configs/sync.sh
```

설정 파일을 맥 → 저장소로 복사하고, Brewfile과 실제 설치된 패키지의 차이를 보여줍니다. Brewfile은 분류 주석을 유지하기 위해 자동으로 고치지 않으므로, 차이를 보고 직접 반영하거나 Claude Code에 "동기화해"라고 말합니다 (`CLAUDE.md`에 절차가 있습니다).

## 구성

| 경로 | 내용 |
|---|---|
| `configs/install.sh` | 설치 스크립트 (저장소 → 맥). 인자 없이 전부, `install.sh <폴더이름>`으로 하나만 |
| `configs/sync.sh` | 동기화 스크립트 (맥 → 저장소) |
| `configs/Brewfile` | Homebrew로 설치하는 CLI, 폰트, 앱. Xcode는 App Store에서 직접 받습니다 |
| `configs/zsh/.zshrc` | zsh (`awake` 포함) |
| `configs/starship/starship.toml` | 프롬프트 |
| `configs/ghostty/config.ghostty` | 터미널 |
| `configs/fastfetch/config.jsonc` | 시스템 정보 |
| `configs/vim/.vimrc` | vim |
| `configs/vscode/` | VS Code 설정, 확장 목록 |
| `configs/git/.gitconfig` | git |
| `CLAUDE.md` | 이 저장소에서 Claude Code가 동기화할 때 지키는 절차 |

`awake`는 뚜껑을 닫아도 맥이 잠들지 않게 합니다. `awake`는 몇 시간인지 물어보고(Enter는 8시간), `awake 3`은 바로 3시간. Ctrl+C로 끝냅니다.

## 사진

| | |
|---|---|
| ![Fastfetch](images/fastfetch.png) | ![awake](images/awake.png) |
| ![Vim](images/vim.png) | |

![VS Code](images/vscode.png)
