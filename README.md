# 우리가 간 곳 — 설치 안내

지도에 핀을 꽂아 둘이 같이 쓰는 장소 기록장이에요. 비용 0원, 카드 등록 없이 만들 수 있어요.
처음 한 번 설정하는 데 30~40분쯤 걸려요. 아래 순서대로 하세요. 이 작업은 PC에서 하는 게 편해요.

**들어 있는 파일**
- `index.html`: 사이트 본체
- `config.js`: 키를 넣는 설정 파일 (이 파일만 고치면 돼요)
- `setup.sql`: Supabase에 한 번 실행할 설정
- `.github/workflows/keep-awake.yml`: Supabase가 멈추지 않게 3일마다 깨우는 자동 작업

---

## 1단계. GitHub에 사이트 올리기

1. github.com에 가입하고 로그인해요.
2. 오른쪽 위 **＋ → New repository**를 눌러요.
   - Repository name: `uri-map` (다른 이름도 돼요)
   - **Public**으로 선택해요 (무료 호스팅 조건이에요)
   - Create repository를 눌러요
3. **uploading an existing file**을 눌러 `index.html`, `config.js`, `setup.sql`, `README.md`를 끌어다 놓고 **Commit changes**를 눌러요.
4. 자동 깨우기 파일은 숨김 폴더라 끌어다 놓으면 빠질 수 있어요. 아래 방법으로 따로 만들어요.
   - **Add file → Create new file**을 눌러요
   - 파일 이름 칸에 `.github/workflows/keep-awake.yml`을 그대로 입력해요
   - `keep-awake.yml` 내용을 전부 복사해 붙여넣고 **Commit changes**를 눌러요
5. 저장소의 **Settings → Pages**로 가요.
   - Source: **Deploy from a branch**
   - Branch: **main**, 폴더 **/ (root)** → Save
   - 1~2분 뒤 `https://내아이디.github.io/uri-map/` 주소가 생겨요. 이게 사이트 주소예요.

## 2단계. 카카오 지도 키 받기

1. developers.kakao.com에 카카오 계정으로 로그인해요.
2. **내 애플리케이션 → 애플리케이션 추가하기**에서 앱 이름(예: 우리가 간 곳)을 정하고 저장해요.
3. 앱 관리 화면에서 **카카오맵 → 사용 설정**의 상태를 **ON**으로 바꿔요.
4. **앱 키**에서 **JavaScript 키**를 복사해 둬요.
5. **플랫폼 키(또는 플랫폼) → JavaScript SDK 도메인**에 `https://내아이디.github.io`를 등록해요.
   (뒤에 `/uri-map`은 붙이지 않아요)

> 카카오맵 무료 사용량은 개발자 계정에서 **처음으로** 카카오맵을 켠 앱 하나에만 주어져요. 다른 앱을 먼저 만들었다면 그 앱의 키를 쓰세요.

## 3단계. Supabase 만들기 (기록·사진 저장소)

1. supabase.com에 GitHub 계정으로 가입해요.
2. **New project**를 눌러요.
   - Region: **Northeast Asia (Seoul)**
   - Database password는 아무거나 정하고 따로 적어둬요
3. 프로젝트가 만들어지면 왼쪽 메뉴의 **SQL Editor**로 가요. `setup.sql` 내용을 통째로 붙여넣고 **Run**을 눌러요. "Success"가 나오면 돼요.
4. 둘의 계정을 만들어요.
   - **Authentication → Users → Add user → Create new user**
   - 내 이메일과 비밀번호를 입력하고, **Auto Confirm User**를 체크하고 만들어요
   - 여자친구분 이메일로 한 번 더 만들어요
5. 아무나 가입하지 못하게 막아요.
   - **Authentication → Sign In / Providers**(또는 Settings)에서 **Allow new users to sign up**을 꺼요
6. **Project Settings → API**(또는 API Keys)에서 아래 두 값을 복사해 둬요.
   - **Project URL** (https://xxxx.supabase.co)
   - **anon public** 키
   - ⚠️ `service_role` 키는 절대 쓰지 마세요. 이 키는 모든 권한을 가진 비밀 키예요.

## 4단계. config.js에 키 넣기

1. GitHub 저장소에서 `config.js`를 열고 연필(✏️) 아이콘을 눌러요.
2. 아래 값을 바꿔요.
   - `SUPABASE_URL` → 3단계에서 복사한 Project URL
   - `SUPABASE_ANON_KEY` → anon public 키
   - `KAKAO_JS_KEY` → 2단계에서 복사한 JavaScript 키
   - `NAMES` → 두 사람의 로그인 이메일과 화면에 보일 이름
3. **Commit changes**를 누르고 1~2분 기다려요.

> 저장소가 공개라서 이 키들이 남에게 보일 수 있는데 괜찮아요. 카카오 키는 등록한 도메인에서만 작동하고, Supabase anon 키는 로그인한 두 사람만 데이터를 읽고 쓸 수 있게 막혀 있어요.

## 5단계. 자동 깨우기 켜기

1. GitHub 저장소의 **Settings → Secrets and variables → Actions → New repository secret**으로 가요.
   - Name `SUPABASE_URL`, Secret에 Project URL
   - Name `SUPABASE_ANON_KEY`, Secret에 anon public 키
2. **Actions** 탭으로 가요. 처음이면 사용 허용 버튼을 눌러요.
3. 왼쪽 **keep-supabase-awake → Run workflow**로 한 번 직접 실행해 봐요. 초록 체크가 뜨면 성공이에요.
   이제 3일마다 알아서 실행돼요.

## 6단계. 써보기

1. 사이트 주소(`https://내아이디.github.io/uri-map/`)를 열고 로그인해요.
2. **＋ 새 기록**에서 상호명을 적고 **검색**을 누르면 후보 목록이 떠요. 하나 고르면 주소와 위치가 자동으로 채워져요.
3. 저장하면 지도에 핀이 꽂히고, 그 위치로 확대돼요.
4. 핀을 누르면 기록이 보이고, **수정**과 **삭제**를 할 수 있어요.
5. **모아보기**를 누르면 날짜순 카드 목록이 나와요. 카드를 누르면 그 핀으로 이동해요.
6. 폰에서는 브라우저 메뉴의 **홈 화면에 추가**를 누르면 앱처럼 쓸 수 있어요.

여자친구분에게는 사이트 주소와 3단계에서 만든 이메일·비밀번호를 알려주면 돼요.

---

## 잘 안 될 때

- **지도가 안 뜸**: 카카오의 JavaScript SDK 도메인이 `https://내아이디.github.io`로 정확히 등록됐는지, 카카오맵 사용 설정이 ON인지 확인해요.
- **로그인이 안 됨**: Supabase Users에서 계정을 만들 때 Auto Confirm을 체크했는지 확인해요.
- **저장이 안 됨**: `setup.sql`을 끝까지 실행했는지 확인해요. (SQL Editor에서 다시 실행해도 괜찮아요)
- **상대방 입력이 바로 안 보임**: 화면을 한 번 껐다 켜거나 새로고침하면 반영돼요.

## 무료 한도 (2026년 12월 기준)

- 카카오 장소 검색: 하루 10만 건, 지도 표시: 하루 30만 건
- Supabase: 기록 0.5GB, 사진 1GB (사진을 줄여서 올리므로 약 3,000장)
