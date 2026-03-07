# System Patterns

## 아키텍처
```
Home (소개 + 랜딩) → BoardPosts / BlogPosts
                        ↓
                   Comments (nested)
```

## 모델 관계
- BoardPost has_many BoardComment
- BlogPost has_many BlogComment

## 컨트롤러 구조
- HomeController: index
- BoardPostsController: index, show, new, create
- BoardCommentsController: create
- BlogPostsController: index, show, new, create
- BlogCommentsController: create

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
