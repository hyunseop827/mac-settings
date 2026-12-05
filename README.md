# Mac 설정

새 맥을 지금 맥과 같게 만드는 설정 모음. 프로그램(Brewfile)과 터미널·VS Code 설정만 다룹니다.

![터미널](images/ls.png)

## 포맷 후

1. [Homebrew](https://brew.sh) 설치
2. 저장소 받기

   ```sh
   git clone git@github.com:hyunseop827/mac-settings.git ~/Developer/Settings
   ```

3. 설치 스크립트 실행. 프로그램 설치 → 설정 파일 복사 → VS Code 확장 순으로 돌고, 끝에 안 된 단계와 다시 돌릴 명령이 나옵니다.

   ```sh
   ~/Developer/Settings/configs/install.sh
   ```

4. 직접 마무리
   - `gh auth login` (SSH 선택, 키 업로드까지 해 줌)
   - `claude`, `codex` 한 번씩 실행해 로그인
   - Ghostty 완전히 종료 후 다시 열기
   - 입력 소스에 한국어 2벌식 추가
   - 배경화면: `images/wallpaper.png`
   - Xcode, KakaoTalk은 App Store에서
   - Dock·트랙패드·다크 모드·앱 설정은 시스템 설정에서

## 평소에

맥에서 설정을 바꾼 뒤 저장소로 가져옵니다.

```sh
~/Developer/Settings/configs/sync.sh
```

- 설정 파일(zsh, git, vim, starship, fastfetch, ghostty, vscode)을 맥 → 저장소로 복사
- VS Code 확장 목록 갱신
- Brewfile과 실제 설치된 패키지의 차이를 보여줌. Brewfile은 자동으로 안 고치니 차이를 보고 직접 한 줄 넣거나, Claude Code에 "동기화해"라고 하면 됨

그다음 `git commit`, `git push`.

한 단계만 다시 적용하려면 이름을 붙입니다. 이름은 `configs/` 안의 파일·폴더 이름입니다.

```sh
~/Developer/Settings/configs/install.sh vscode
```

## 구성

| 경로 | 내용 |
|---|---|
| `configs/Brewfile` | 설치할 프로그램 |
| `configs/install.sh` | 저장소 → 맥 |
| `configs/sync.sh` | 맥 → 저장소 |
| `configs/zsh` `starship` `ghostty` `fastfetch` | 터미널 (`awake` 함수 포함: `awake`는 시간 물어보고, `awake 3`은 바로 3시간) |
| `configs/vim` `vscode` `git` | 에디터, git |
| `images/` | 스크린샷, 배경화면 |
