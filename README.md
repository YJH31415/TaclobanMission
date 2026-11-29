# TACLOBAN MISSION

타클로반 선교 준비와 현지 활동을 위한 반응형 웹 애플리케이션입니다.

## 포함된 화면
- 홈: 제목, 슬로건, 출국 D-Day, 배경 이미지
- 글래스모피즘 좌측 메뉴 및 메뉴 슬라이드 애니메이션
- 선교 자세히 보기, About 타클로반, 신청 안내
- 날짜별 일정, 준비물 체크리스트
- 영어·와라이어 학습, Q&A
- 선교 갤러리 UI, CCM 플레이어 UI, 비행 정보 UI
- 관리자 데모 화면과 Tropical / Ocean / Youth / Pastel 테마
- 모바일·태블릿·PC 반응형 레이아웃

## 기술
- Next.js 15 / React 19 / TypeScript
- Framer Motion / Lucide React
- Supabase용 PostgreSQL 스키마 초안: `supabase/schema.sql`

## 실행
```bash
npm install
npm run dev
```
브라우저에서 http://localhost:3000 을 엽니다.

## 현재 구현 상태와 제한
현재 저장소에는 화면 확인을 위한 프론트엔드 프로토타입이 올라가 있습니다. 관리자 화면의 초기 비밀번호 0000은 데모용이며, 콘텐츠 변경은 현재 브라우저의 localStorage에만 저장됩니다. 따라서 다른 사용자에게 자동으로 공유되지 않고, 신청 정보·갤러리·CCM 파일도 실제 서버에 저장되지 않습니다. 지도는 연결 전 디자인 플레이스홀더입니다.

## 실제 공동 운영을 위한 다음 작업
1. Supabase 프로젝트를 생성합니다.
2. SQL Editor에서 `supabase/schema.sql`을 실행합니다.
3. Storage에 `mission-gallery`, `mission-audio`, `mission-covers`, `mission-home` 버킷을 만듭니다.
4. `.env.example`을 `.env.local`로 복사하고 Supabase URL 및 anon key를 입력합니다.
5. Supabase Auth로 관리자 계정을 만들고 관리자 전용 RLS 쓰기 정책을 설정합니다.
6. 프론트엔드의 localStorage 데모 저장 로직을 Supabase CRUD 및 Storage 업로드로 교체합니다.
7. 신청자 개인정보는 관리자만 열람하도록 별도 정책을 적용합니다.

**보안 주의:** 0000은 실제 서비스 비밀번호로 사용하지 마세요. 운영 환경에서는 Supabase Auth, 서버 측 권한 확인, RLS를 적용해야 합니다. CCM 오디오와 가사는 업로드 전 사용 권한을 확인해야 합니다.

## 지도 및 배포
MapLibre GL JS는 지도 렌더링 라이브러리이며 지도 타일을 직접 제공하지 않습니다. 실제 About 지도를 표시하려면 타일 제공자의 style URL이 필요합니다. 배포는 GitHub 저장소를 Vercel에 연결하고 환경 변수를 등록하는 방식을 권장합니다.
