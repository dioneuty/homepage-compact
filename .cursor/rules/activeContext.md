# Active Context

## 현재 상태
- 홈, 게시판, 블로그, 유튜브, 갤러리 페이지 구현 완료
- bin/dev Windows 호환 (Ruby 스크립트로 변환)
- bin/rails.cmd: Windows에서 rails 실행 시 "열기" 대화상자 방지

## 최근 변경
- GitHub Actions: `bin/brakeman`, `bin/rubocop`, `bin/rails` 등 shebang을 `#!/usr/bin/env ruby`로 통일(Windows 전용 `ruby.exe`는 Ubuntu 러너에서 exit 126 유발). `config/routes.rb`는 Omakase `only: [ :create ]` 스타일로 RuboCop 통과
- 유튜브 썸네일: `img.youtube.com` 순차 시도(maxres → hq → default) + 약 120×90 CDN 플레이스홀더 감지(`onload`) + 최종 `app/assets/images/youtube_thumbnail_placeholder.svg`; 뷰는 `youtube_thumbnail_image_tag`
- 소스 주석: `app/models`, `controllers`, `application_helper`, Stimulus 컨트롤러에 한국어 요약 주석(병렬 에이전트·디렉터리 분할)
- 메모리뱅크: `techContext`에 디렉터리·Stimulus·PWA(비활성)·CI 위치 요약, `systemPatterns`에 라우트 패턴, `projectbrief`/`productContext` 개요 정합
- 갤러리: GalleryPhoto 모델, Active Storage, 썸네일 그리드, 상세 페이지, 단일/대량 업로드
- 갤러리 variant: 개발(Windows) mini_magick, 배포(Docker) libvips
- thumbnail_for_display: variant 실패 시 원본 폴백
- 유튜브 관리: 단일/대량 등록, 모달 재생, cleanup_invalid

## 다음 고려사항
- 페이지네이션 (kaminari/pagy)
- 게시글 수정/삭제 (토큰 또는 비밀번호 기반)
