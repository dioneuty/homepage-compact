# Active Context

## 현재 상태
- 홈, 게시판, 블로그, 유튜브, 갤러리, 코인 시세 페이지 구현 완료
- bin/dev Windows 호환 (Ruby 스크립트로 변환)
- bin/rails.cmd: Windows에서 rails 실행 시 "열기" 대화상자 방지

## 최근 변경
- 코인 시세: `GET /coin_prices`, `CoinGeckoPrices`(CoinGecko `coins/markets` 단일 호출·7일 SVG 스파크라인), `ApplicationHelper#coin_change_cell`, `#coin_sparkline_tag`
- 홈페이지 설정: 네비 톱니바퀴 → `modal` + `site_settings` Stimulus, `localStorage` 키 `siteSettings`(layoutWidth, fontFamily). CSS 변수 `--site-max-width`, `--site-font-family` + `.site-layout-inner`(네비·메인). head 인라인 스크립트로 초기 적용. 부분 템플릿 `layouts/_site_settings_modal`
- GitHub Actions: Checkout 후 `chmod +x bin/*`; `bin/*` shebang `#!/usr/bin/env ruby`; `git update-index --chmod=+x`로 저장소에 실행 비트 유지. `scan_ruby`는 Brakeman + `bundler-audit`(예: `action_text-trix` ≥ 2.1.17)
- CI 테스트: `test/application_system_test_case.rb`, `test/system/home_test.rb`(홈 랜딩 스모크). Dependabot PR은 락파일만 어긋나면 `bundle` exit 16 가능 → 로컬 `bundle update <gem>` 후 머지 권장
- `solid_queue` 1.4.x 등 젬 업데이트 시 `Gemfile.lock` 정합성 유지. `.gitignore`에 `/vendor/bundle`(로컬 deployment 설치 경로)
- 유튜브 썸네일: `img.youtube.com` 순차 시도(maxres → hq → default) + 약 120×90 CDN 플레이스홀더 감지(`onload`) + 최종 `app/assets/images/youtube_thumbnail_placeholder.svg`; 뷰는 `youtube_thumbnail_image_tag`
- 소스 주석: `app/models`, `controllers`, `application_helper`, Stimulus 컨트롤러에 한국어 요약 주석(병렬 에이전트·디렉터리 분할)
- 갤러리: GalleryPhoto, Active Storage, 썸네일 그리드, 단일/대량 업로드; variant 개발 mini_magick·배포 libvips
- 유튜브 관리: 단일/대량 등록, 모달 재생, cleanup_invalid
- 2025-03-21: Memory Bank 6종 전체 리뷰 — `techContext`에 Stimulus(`site_settings` 등)·Cursor 경로(Memory Bank / 프로젝트·전역 스킬) 보강, `progress` 동기화

## 다음 고려사항
- 페이지네이션 (kaminari/pagy)
- 게시글 수정/삭제 (토큰 또는 비밀번호 기반)
