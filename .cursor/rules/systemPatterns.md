# System Patterns

## 아키텍처
```
Home (소개 + 랜딩) → BoardPosts / BlogPosts / YoutubeVideos
                        ↓
                   Comments (nested)     썸네일 그리드 → 모달 재생
```

## 모델 관계
- BoardPost has_many BoardComment
- BlogPost has_many BlogComment
- YoutubeVideo: video_id, title (독립 모델)

## 컨트롤러 구조
- HomeController: index
- BoardPostsController: index, show, new, create
- BoardCommentsController: create
- BlogPostsController: index, show, new, create
- BlogCommentsController: create
- YoutubeVideosController: index, new, create, edit, update, destroy, bulk_new, bulk_create, cleanup_invalid

## 유튜브
- URL에서 video_id 추출: youtube.com/watch?v=, youtu.be/, embed/
- YouTube oEmbed API: 제목 자동 수집 (fetch_title_from_youtube)
- invalid_on_youtube?: 404 응답 시 true (삭제/비공개 영상)
- Stimulus video_modal_controller: 썸네일 클릭 → iframe 재생

## 검색
- GET /board_posts?q=검색어&search_in=title|content|author_name|title_content
- Stimulus modal_controller로 모달 열기/닫기

## 테마
- Stimulus theme_controller
- html.dark 클래스 + localStorage
- head 인라인 스크립트로 초기 로드 시 깜빡임 방지

## Tailwind
- @source로 app/views/**/*.erb, app/javascript/**/*.js 스캔
- class 기반 다크 모드: @custom-variant dark
