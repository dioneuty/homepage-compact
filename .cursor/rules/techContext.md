# Tech Context

## 기술 스택
- **Rails**: 8.1.2
- **DB**: SQLite3
- **에셋**: Propshaft, tailwindcss-rails (Tailwind v4)
- **JS**: Importmap, Turbo, Stimulus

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
- Stimulus: app/javascript/controllers/ (modal, theme, video_modal)

## 유튜브 관련
- 모델: app/models/youtube_video.rb (extract_video_id, fetch_title_from_youtube, invalid_on_youtube?)
- 뷰: app/views/youtube_videos/
- Net::HTTP, JSON로 oEmbed API 호출
