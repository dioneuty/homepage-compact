# Active Context

## 현재 상태
- 홈, 게시판, 블로그, 유튜브 관리 페이지 구현 완료
- bin/dev Windows 호환 (Ruby 스크립트로 변환)

## 최근 변경
- 유튜브 관리: 단일/대량 등록, YouTube oEmbed로 제목 자동 수집, 썸네일 그리드, 모달 재생
- 유효하지 않은 영상 자동 삭제: oEmbed 404 응답 시 DB에서 삭제 (cleanup_invalid)
- 제목 미존재 시 index 로드 시 자동 보완

## 다음 고려사항
- 페이지네이션 (kaminari/pagy)
- 게시글 수정/삭제 (토큰 또는 비밀번호 기반)
