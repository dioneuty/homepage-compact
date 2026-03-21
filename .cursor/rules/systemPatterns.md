# System Patterns

## 아키텍처
```
Home (소개 + 랜딩) → BoardPosts / BlogPosts / YoutubeVideos / GalleryPhotos / CoinPrices
                        ↓
                   Comments (nested)     썸네일 그리드 → 모달/상세
```

## 모델 관계
- BoardPost has_many BoardComment
- BlogPost has_many BlogComment
- YoutubeVideo: video_id, title (독립 모델)
- GalleryPhoto: has_one_attached :image (Active Storage)

## 컨트롤러 구조
- HomeController: index
- BoardPostsController: index, show, new, create
- BoardCommentsController: create
- BlogPostsController: index, show, new, create
- BlogCommentsController: create
- YoutubeVideosController: index, new, create, edit, update, destroy, bulk_new, bulk_create, cleanup_invalid
- GalleryPhotosController: index, show, new, create, edit, update, destroy, bulk_new, bulk_create
- CoinPricesController: index (읽기 전용, 외부 API)

## 코인 시세
- `CoinGeckoPrices.fetch_rows`: `Net::HTTP` → `/api/v3/coins/markets`(한 요청), `Rails.cache` 키 `coin_gecko/markets_sparkline_v1`, 예외 시 `[]`
- 뷰: `coin_prices/index`, 네비·홈 카드 링크

## 라우트 패턴
- `resources :youtube_videos, except: :show` — 상세 URL 없음. `collection`: `bulk_new`, `bulk_create`, `cleanup_invalid`
- `resources :gallery_photos` — REST 전부. `collection`: `bulk_new`, `bulk_create`
- 헬스: `GET /up` (Rails health check)
- `get "coin_prices"` → `coin_prices#index`, `as: :coin_prices`

## 유튜브
- URL에서 video_id 추출: youtube.com/watch?v=, youtu.be/, embed/
- YouTube oEmbed API: 제목 자동 수집 (fetch_title_from_youtube)
- invalid_on_youtube?: 404 응답 시 true (삭제/비공개 영상)
- 썸네일: DB에 이미지 바이트 없음. CDN URL만 사용 (`YoutubeVideo#thumbnail_url` maxres, `#thumbnail_url_hq` hqdefault, `#thumbnail_fallback_url` default)
- 목록 이미지: `ApplicationHelper#youtube_thumbnail_image_tag` — `data-thumb-srcs`에 URL 파이프라인(구분자 `|||`), `onerror`로 다음 URL, `onload`에서 naturalWidth/Height ≤121×91이면 CDN 기본 플레이스홀더로 보고 다음 URL; 마지막은 Propshaft 정적 SVG
- Stimulus video_modal_controller: 썸네일 클릭 → iframe 재생

## 갤러리 (Active Storage)
- GalleryPhoto: title, caption(선택), has_one_attached :image
- 저장: storage/ (DB는 메타데이터만)
- thumbnail_for_display: variant(400×300) 시도, 실패 시 원본 폴백
- variant_processor: development mini_magick, production libvips(기본)

## 검색
- GET /board_posts?q=검색어&search_in=title|content|author_name|title_content
- Stimulus modal_controller로 모달 열기/닫기

## 테마
- Stimulus theme_controller
- html.dark 클래스 + localStorage
- head 인라인 스크립트로 초기 로드 시 깜빡임 방지

## 홈페이지 설정(레이아웃)
- 레이아웃 래퍼 `data-controller="modal site-settings"`: 네비 톱니 → `modal#open`, `layouts/_site_settings_modal`
- Stimulus `site_settings_controller`: `localStorage` `siteSettings` JSON, 너비 프리셋(rem) → `--site-max-width`, 글꼴 → `--site-font-family`, 웹폰트 시 `<link data-site-font-link>` 주입(Google Fonts / jsDelivr Pretendard)
- `.site-layout-inner`: 네비 내부·`<main>` 공통 max-width. `application.css`에서 `body { font-family: var(--site-font-family, …) }`

## Tailwind
- @source로 app/views/**/*.erb, app/javascript/**/*.js 스캔
- class 기반 다크 모드: @custom-variant dark

## CI·코드 스타일
- nested `only:` 배열은 RuboCop Omakase: `only: [ :create ]` (공백 포함)
- 원격 CI는 Linux; `bin/*` shebang `ruby.exe`면 실패(exit 126), 실행 비트 없으면 `Permission denied`(126) — 워크플로에 `chmod +x bin/*`, 저장소에 `git update-index --chmod=+x`
- Dependabot PR만 `bundle` exit 16 등으로 깨지면 `Gemfile.lock`을 로컬에서 `bundle update`로 맞춘 뒤 머지하는 패턴이 안전
