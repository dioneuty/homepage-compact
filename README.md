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
- **다크/라이트 모드**: 네비게이션 토글로 전환
- **검색**: 게시판 검색 아이콘 클릭 시 모달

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

## 테스트

```bash
rails test
```

## 배포

- Kamal, Docker 지원 (Gemfile 포함)
- `rails db:migrate RAILS_ENV=production` 후 배포
