# Progress

## 완료
- [x] Tailwind CSS 설정
- [x] BoardPost, BoardComment, BlogPost, BlogComment 모델
- [x] 홈 소개 페이지 (서비스 소개, 바로가기 카드)
- [x] 게시판·블로그 CRUD, 댓글
- [x] 검색 (게시판·블로그) - 제목, 제목+내용, 내용, 글쓴이, 모달 UI
- [x] 다크/라이트 모드 토글
- [x] bin/dev Windows 호환
- [x] Tailwind @source (ERB/JS 스캔)
- [x] 유튜브 관리: YoutubeVideo 모델, CRUD, 단일/대량 등록
- [x] 유튜브: YouTube oEmbed로 제목 자동 수집, 썸네일 그리드, 모달 재생
- [x] 유튜브 썸네일: CDN 순차 폴백 + 저해상 플레이스홀더 감지 + 로컬 SVG 기본 이미지 (`youtube_thumbnail_image_tag`)
- [x] 유효하지 않은 영상 자동 삭제 (cleanup_invalid, 404 기준)
- [x] 갤러리: GalleryPhoto, Active Storage, 썸네일 그리드, 상세 페이지
- [x] 갤러리: 단일/대량 업로드, 제목/캡션(선택), variant(개발 mini_magick, 배포 libvips)
- [x] bin/rails.cmd (Windows 실행 호환)
- [x] GitHub Actions용 `bin/` shebang 정리 (`ruby`, Ubuntu 러너 호환)
- [x] CI RuboCop: `config/routes.rb` 배열 리터럴 공백 Omakase 준수
- [x] 앱 소스 한국어 주석(모델·컨트롤러·헬퍼·Stimulus, 비명확·도메인 위주)
- [x] CI: Checkout 후 `chmod +x bin/*`, `bundler-audit` 통과용 `action_text-trix` 등 젬 정합성
- [x] 시스템 테스트: `test/application_system_test_case.rb`, `test/system/home_test.rb`
- [x] 홈페이지 설정 모달: 콘텐츠 너비·글꼴, localStorage, head 부트 스크립트
- [x] 코인 시세: CoinGecko, `CoinGeckoPrices`, `/coin_prices`, 테스트·README
- [x] `solid_queue` 등 젬 마이너 업데이트 시 `Gemfile.lock` 정리; `.gitignore`에 `/vendor/bundle`

## 미구현
- [ ] 게시글/댓글 수정·삭제
- [ ] 페이지네이션

## 알려진 이슈
- GitHub Actions 요약에 `actions/cache` 등 Node 20 deprecation 경고가 보일 수 있음(필요 시 액션 메이저 버전 업그레이드로 완화)
- Dependabot이 연 `Bump …` PR이 CI에서만 실패하면, 브랜치의 `Gemfile.lock`이 불완전할 수 있음 → 로컬 `bundle update <gem>` 후 푸시하거나 PR 닫고 수동 반영

## 저장소와 문서 동기화
- 2025-03-21: Memory Bank 전 파일 리뷰 후 `techContext`(Stimulus 목록 보강)·`activeContext`·본 `progress` 반영.
- 이후 큰 기능 추가 시 `progress`·`activeContext`를 함께 갱신할 것.
