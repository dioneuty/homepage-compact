# Home Compact

게시판과 블로그 기능을 갖춘 Rails 8 웹 애플리케이션입니다.

## 기술 스택

- Ruby on Rails 8.1
- SQLite3
- Tailwind CSS v4 (tailwindcss-rails)
- Turbo / Stimulus
- Propshaft

## 기능

- **게시판**: 익명 게시글 작성, 댓글, 검색(제목/내용/글쓴이/제목+내용)
- **블로그**: 익명 글 작성, 댓글
- **유튜브**: 영상 등록(단일/대량), 썸네일 그리드, 모달 재생, 유효하지 않은 영상 삭제
- **갤러리**: 사진 업로드(단일/대량), 썸네일 그리드, 상세 페이지, 제목/캡션(선택)
- **다크/라이트 모드**: 네비게이션 토글로 전환
- **홈페이지 설정**: 네비 톱니바퀴 → 모달에서 콘텐츠 너비·글꼴 선택 (값은 브라우저 `localStorage`에만 저장)
- **검색**: 게시판 검색 아이콘 클릭 시 모달
- **코인 시세**: CoinGecko `coins/markets` **한 번의 요청**으로 KRW·24h 변동·7일 스파크라인(SVG). 서버 `Rails.cache` 약 5분, 429 시 재시도·마지막 성공 결과(stale) 폴백. 목록은 [`app/services/coin_gecko_prices.rb`](app/services/coin_gecko_prices.rb) 의 `COINS`

## 시작하기

### 사전 요구사항

- Ruby 4.0+
- Bundler

### 설치

```bash
bundle install
rails db:migrate
```

### 실행

```bash
ruby bin/dev
```

- Rails 서버와 Tailwind watch가 함께 실행됩니다.
- 브라우저에서 http://localhost:3000 접속

> **Windows**: `bin/dev`는 Ruby 스크립트입니다. 터미널에서 `ruby bin/dev`로 실행하세요. (파일 더블클릭 X)

### Rails 서버만 실행

```bash
rails server
```

Tailwind 클래스 추가 시 수동 빌드:

```bash
rails tailwindcss:build
```

## 라우트

| 경로 | 설명 |
|------|------|
| `/` | 홈 |
| `/board_posts` | 게시판 목록 |
| `/board_posts/new` | 게시글 작성 |
| `/blog_posts` | 블로그 목록 |
| `/blog_posts/new` | 블로그 글 작성 |
| `/youtube_videos` | 유튜브 목록 |
| `/gallery_photos` | 갤러리 목록 |
| `/gallery_photos/new` | 사진 추가 |
| `/gallery_photos/bulk_new` | 사진 대량 등록 |
| `/coin_prices` | 코인 시세 |

## 갤러리 (Active Storage)

- **저장**: `storage/` 폴더 (DB에는 메타데이터만)
- **이미지 처리**: 개발(Windows) mini_magick(ImageMagick), 배포(Docker) libvips
- **썸네일**: 400×300 variant, 실패 시 원본 폴백
- **지원 형식**: JPEG, PNG, WebP, GIF (최대 10MB)

### Windows 개발 시 ImageMagick

갤러리 썸네일 variant 사용을 위해 ImageMagick 설치 권장:
- https://imagemagick.org/script/download.php
- 설치 시 "Add application directory to your system path" 선택

## 테스트

```bash
rails test
```

## 배포

- Kamal, Docker 지원 (Gemfile 포함)
- `rails db:migrate RAILS_ENV=production` 후 배포
