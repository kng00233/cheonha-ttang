# 천하 땅따먹기

삼국지 배경의 모바일 세로형 실시간 전략 게임 프로토타입.
세력을 골라 천하 지도의 성 39곳을 차지하고, 성을 공격하면 도트 병사들이 부딪히는 땅따먹기 전투가 펼쳐진다.

- 빌드 도구 없음: `index.html` 파일 하나에 전부 들어 있음 (HTML + CSS + Canvas JS)
- 외부 의존성: Google Fonts(Black Han Sans, Noto Sans KR)만 사용

## 로컬에서 실행

`index.html`을 브라우저로 열면 바로 실행된다.
폰으로 테스트하려면 같은 와이파이에서 간단한 서버를 띄운다.

```bash
npx serve .
# 또는
python -m http.server 8000
```

## GitHub에 올리기

1. GitHub에서 새 저장소 생성 (예: `cheonha-ttang`, README 추가 체크 해제)
2. 이 폴더에서:

```bash
git init
git add .
git commit -m "천하 땅따먹기 프로토타입"
git branch -M main
git remote add origin https://github.com/<내 아이디>/cheonha-ttang.git
git push -u origin main
```

Eclipse(EGit)를 쓴다면: 프로젝트 Import → 우클릭 Team > Share Project → Git 저장소 생성 → Commit and Push.

## Vercel로 배포

1. https://vercel.com 에 GitHub 계정으로 로그인
2. Add New → Project → `cheonha-ttang` 저장소 Import
3. Framework Preset: **Other**, Build Command / Output Directory 비워두기 → Deploy
4. 발급된 `https://cheonha-ttang.vercel.app` 같은 주소로 접속

이후 `main`에 push할 때마다 자동으로 다시 배포된다. 다른 브랜치에 push하면 미리보기 주소가 따로 생긴다.

## 게임 구조 (index.html 안)

| 영역 | 내용 |
| --- | --- |
| data | 세력 8개(`FAC`), 도시 39곳(`CT`, `OWN`), 영웅 150명(`HD`, 앞 44명 순서 고정), 초상화(`portraitCanvas`), 스킬 6종(`SK`) |
| 천하 지도 | 실시간 진행, 도시 병력 증가, 장수 최대 3명 동반 출진(`dispatch`), AI 세력(`mAI`), 자동 전투(`autoResolve`) |
| 전투 | 12×18 타일 땅따먹기, 병종 상성(창병→기병→궁수→창병), 동반 장수 능력치 합산(`lead`), 장수별 스킬 버튼, 2분 30초 제한 |

밸런스를 바꾸려면 `grow`(도시 병력 증가), `bRate`(전투 중 생산), `U`(병종 능력치), `SK`(스킬 대기시간)를 조정하면 된다.

## 다음에 해볼 것

- (완료) 저장/불러오기: 로그인, 슬롯 3개, Supabase 계정 저장
- 픽셀 에셋으로 그래픽 교체
- 밸런스 조정, 영웅 추가, 내정 요소
