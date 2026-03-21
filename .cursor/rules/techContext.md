# Tech Context

## 기술 스택
- **Rails**: 8.1.2
- **DB**: SQLite3
- **에셋**: Propshaft, tailwindcss-rails (Tailwind v4)
- **JS**: Importmap, Turbo, Stimulus

## 프로젝트 구조 (요약)
```
app/
  controllers/     home, board_posts, board_comments, blog_posts, blog_comments,
                   youtube_videos, gallery_photos, coin_prices
  services/        coin_gecko_prices (CoinGecko HTTP + 캐시)
  models/          BoardPost, BoardComment, BlogPost, BlogComment,
                   YoutubeVideo, GalleryPhoto (+ ApplicationRecord)
  views/           리소스별 디렉터리, layouts/, home/, pwa/ (manifest·service-worker 템플릿)
  javascript/      application.js, controllers/* (Stimulus — importmap이 자동 로드)
  assets/          tailwind/application.css → builds/tailwind.css; images/ (정적 SVG 등, Propshaft)
config/            routes.rb, database.yml, importmap.rb, storage.yml, environments/
.gitignore         `/vendor/bundle` 등 (로컬 `bundle install --deployment` 산출물 제외)
db/                migrate/, schema.rb (Active Storage 테이블 + 도메인 테이블)
storage/, tmp/storage/   Active Storage 로컬 파일
test/              Minitest: models·fixtures, `application_system_test_case.rb`, `system/*_test.rb`
.github/           workflows/ci.yml; dependabot.yml (Bundler·GitHub Actions 주간 업데이트 PR)
bin/               dev, rails, rubocop, brakeman, bundler-audit 등 — shebang은 `#!/usr/bin/env ruby`(Linux CI·GitHub Actions 호환). Windows에서 `rails` 더블클릭 시에는 `rails.cmd` 사용
```
- **Stimulus**: `config/importmap.rb`에서 `pin_all_from "app/javascript/controllers"` — `eagerLoadControllersFrom`으로 `*_controller.js`만 등록(hello, modal, site_settings, theme, video_modal).
- **PWA**: `app/views/pwa/`에 템플릿 있음. `config/routes.rb`의 PWA 라우트와 `application.html.erb`의 manifest 링크는 주석 처리된 상태(미활성).

## 개발 실행
```powershell
ruby bin/dev
```
- Windows: bin/dev는 Ruby 스크립트 (foreman 또는 직접 spawn)
- Rails 서버 + tailwindcss:watch 동시 실행

## Tailwind
- 소스: app/assets/tailwind/application.css
- 빌드: app/assets/builds/tailwind.css
- watch 실행 시 ERB/JS 변경 감지 → 자동 빌드

## 주요 파일
- 라우트: config/routes.rb
- 레이아웃: app/views/layouts/application.html.erb
- 홈: app/views/home/index.html.erb
- Stimulus: app/javascript/controllers/ (modal, theme, video_modal, site_settings, hello 등 — eager load)

## 코인 시세
- `app/services/coin_gecko_prices.rb`: CoinGecko `coins/markets` 단일 호출, `Rails.cache` 약 5분, 429 시 2초 후 1회 재시도·`markets_last_good` stale 폴백(24h)
- 뷰: `ApplicationHelper#coin_sparkline_tag` — SVG polyline
- 테스트 환경 `config.cache_store = :null_store` — 요청마다 API 호출 가능(네트워크 필요 시 느려질 수 있음)

## 유튜브 관련
- 모델: app/models/youtube_video.rb (extract_video_id, fetch_title_from_youtube, invalid_on_youtube?, thumbnail_url / thumbnail_url_hq / thumbnail_fallback_url)
- 헬퍼: app/helpers/application_helper.rb (`youtube_thumbnail_image_tag`)
- 정적 플레이스홀더: app/assets/images/youtube_thumbnail_placeholder.svg
- 뷰: app/views/youtube_videos/
- Net::HTTP, JSON로 oEmbed API 호출

## CI (GitHub Actions)
- [.github/workflows/ci.yml](.github/workflows/ci.yml): Brakeman, bundler-audit, `bin/importmap audit`, RuboCop(`-f github`), `bin/rails db:test:prepare test`, `test:system` + 실패 시 스크린샷 아티팩트
- Checkout 직후 `chmod +x bin/*` 단계: Windows에서 커밋한 저장소는 `bin/` 실행 비트가 없어 Ubuntu에서 `Permission denied`(exit 126) 날 수 있음. 저장소에는 `git update-index --chmod=+x bin/...`로 모드 기록 권장
- `actions/cache@v4` / `actions/upload-artifact@v4` 사용 시 저장소에 Node 20 deprecation 경고가 뜰 수 있음(동작과 별개로 액션 버전 업 시 완화 가능)

## Dependabot
- [.github/dependabot.yml](.github/dependabot.yml): `bundler`·`github-actions` 주간 PR. `dependabot[bot]`이 Bump PR 생성 — 락파일/플랫폼 불일치 시 CI에서 `bundle` 실패(exit 16 등)할 수 있어, 머지 전 로컬 `bundle install`·`bundle update`로 검증

## Cursor / Memory Bank (에이전트 컨텍스트)
- **프로젝트 Memory Bank**: `.cursor/rules/` — `projectbrief.md`, `productContext.md`, `activeContext.md`, `systemPatterns.md`, `techContext.md`, `progress.md`
- **프로젝트 스킬**: `.cursor/skills/` (및 문서에 따라 `.agents/skills/`)
- **사용자 전역 스킬**: `~/.cursor/skills/` (Windows: `%USERPROFILE%\.cursor\skills\`)

## 갤러리 (Active Storage)
- 모델: app/models/gallery_photo.rb (thumbnail_variant, thumbnail_for_display)
- 뷰: app/views/gallery_photos/ (index, show, new, edit, bulk_new)
- config/environments/development.rb: variant_processor = :mini_magick (Windows)
- Dockerfile: libvips (배포용)
- storage/: 실제 이미지 파일 저장
