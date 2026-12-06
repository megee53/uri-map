// ─────────────────────────────────────────────
// 설정 파일: 이 파일의 값만 본인 것으로 바꾸면 됩니다.
// (README의 순서대로 키를 발급받아 아래에 붙여넣으세요)
// ─────────────────────────────────────────────
window.CONFIG = {
  // Supabase > Project Settings > API 에서 복사
  SUPABASE_URL: 'https://여기에-프로젝트주소.supabase.co',
  SUPABASE_ANON_KEY: '여기에-anon-public-키',

  // 카카오디벨로퍼스 > 내 애플리케이션 > 앱 키 > JavaScript 키
  KAKAO_JS_KEY: '여기에-카카오-JavaScript-키',

  // 누가 쓴 기록인지 표시할 이름 (로그인 이메일: 보여줄 이름)
  NAMES: {
    'me@example.com': '나',
    'her@example.com': '여자친구'
  },

  // 처음 지도를 열었을 때 보이는 위치 (기본: 서울시청)
  START: { lat: 37.5666, lng: 126.9784, level: 8 }
};
