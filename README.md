# 맥 설정

<table>
  <tr>
    <td><img src="images/ls.png" width="480" alt="터미널"></td>
    <td><img src="images/fastfetch.png" width="480" alt="fastfetch"></td>
  </tr>
  <tr>
    <td><img src="images/vim.png" width="480" alt="vim"></td>
    <td><img src="images/vscode.png" width="480" alt="VS Code"></td>
  </tr>
  <tr>
    <td><img src="images/awake.png" width="480" alt="awake"></td>
    <td><img src="images/wallpaper.png" width="280" alt="배경화면"></td>
  </tr>
</table>

포맷 후 한 번에 되돌리기 위한 설정. 프로그램(Brewfile)과 터미널·VS Code 설정만 다룹니다.

## 초기 세팅

1. [Homebrew](https://brew.sh) 설치
2. 저장소 받기 (SSH 키는 아직 없으니 HTTPS로)

   ```sh
   git clone https://github.com/hyunseop827/mac-settings.git ~/Developer/Settings
   ```

3. 설치

   ```sh
   ~/Developer/Settings/configs/install.sh
   ```

   프로그램 설치 → 설정 파일 복사 → VS Code 확장 순으로 돌고, 끝에 안 된 단계와 다시 돌릴 명령이 나옵니다.

4. 직접 마무리
   - `gh auth login` → SSH 선택 (키 생성·업로드까지 해 줌), 그다음 `git -C ~/Developer/Settings remote set-url origin git@github.com:hyunseop827/mac-settings.git`
   - `claude`, `codex` 한 번씩 실행해 로그인
   - Ghostty 완전히 종료 후 다시 열기
   - 시스템 설정: 한국어 2벌식 입력 소스, 배경화면 `images/wallpaper.png`, Dock·트랙패드·다크 모드
   - App Store: Xcode, KakaoTalk

## 동기화

1. 실행

   ```sh
   ~/Developer/Settings/configs/sync.sh
   ```

   설정 파일이 맥 → 저장소로 복사되고, Brewfile과 실제 설치된 프로그램의 차이가 나옵니다.

2. Brewfile을 고칩니다. 직접 한 줄 넣거나 빼도 되고, Claude Code에 "동기화해"라고 시켜도 됩니다.
3. 커밋, 푸시

저장소의 설정 하나를 맥에 다시 적용할 때는 이름을 붙입니다.

```sh
~/Developer/Settings/configs/install.sh ghostty
```

## 구성

| 경로 | 내용 |
|---|---|
| `configs/Brewfile` | 설치할 프로그램 |
| `configs/install.sh` | 저장소 → 맥 |
| `configs/sync.sh` | 맥 → 저장소 |
| `configs/zsh` `starship` `ghostty` `fastfetch` `fetch` | 터미널 (`awake`: 시간 물어봄, `awake 3`: 바로 3시간 안 잠) |
| `configs/vim` `vscode` `git` | 에디터, git |
| `images/` | 스크린샷, 배경화면 |
