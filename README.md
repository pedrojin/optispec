# 렌즈 마크 검색 및 가격 비교 바로가기

실제 렌즈 검색·가격 비교 서비스로 연결하는 설치형 웹 바로가기(PWA)입니다. 검색 기능 자체는 포함하지 않으며, 연결 대상은 [config.js](config.js)의 `appUrl`에서 설정합니다.

## 웹 배포

이 저장소는 빌드 과정이 없는 정적 사이트입니다. GitHub에 저장소를 만든 뒤 기본 브랜치에 파일을 올리고, 저장소의 **Settings → Pages → Build and deployment → Source**에서 **GitHub Actions**를 선택하면 배포 workflow가 사이트를 게시합니다.

배포가 끝나면 Pages 화면에 표시된 HTTPS 주소로 접속합니다. 변경 사항은 기본 브랜치에 push할 때마다 자동으로 다시 배포됩니다.

## 앱처럼 설치

- Android/Chrome: 배포된 HTTPS 주소를 열고 브라우저 메뉴에서 **앱 설치** 또는 **홈 화면에 추가**를 선택합니다.
- iPhone/iPad: Safari에서 주소를 열고 **공유 → 홈 화면에 추가**를 선택합니다.
- Windows: `create-shortcut.ps1`을 실행하면 바탕화면에 서비스 바로가기가 만들어집니다.

PWA 설치와 서비스워커는 HTTPS 또는 localhost에서 동작합니다. GitHub Pages는 HTTPS를 제공합니다.

## 로컬 확인

저장소 폴더에서 간단한 로컬 서버를 실행한 뒤 `http://localhost:8000`에 접속합니다.

```powershell
py -m http.server 8000
```

## 파일 안내

- `index.html`, `style.css`: 바로가기 화면
- `config.js`: 연결할 실제 서비스 주소
- `manifest.webmanifest`, `sw.js`: 설치 정보와 오프라인 캐시
- `assets/lens-mascot.png`: 앱 아이콘 및 화면 이미지
- `.github/workflows/pages.yml`: 기본 브랜치 변경 시 GitHub Pages 배포