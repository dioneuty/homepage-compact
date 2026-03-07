# Project Brief: Home Compact

## 개요
Home Compact는 게시판과 블로그 기능을 갖춘 웹 애플리케이션입니다.

## 핵심 요구사항
- **게시판**: 익명 게시글 작성, 댓글, 제목/내용/글쓴이 검색(모달)
- **블로그**: 익명 글 작성, 댓글, 최신순 목록
- **디자인**: Tailwind CSS, 다크/라이트 모드 토글
- **인증**: 없음 (익명 작성)

## 기술 스택
- Rails 8.1, SQLite3, Turbo/Stimulus
- tailwindcss-rails (Tailwind v4)
- Propshaft (에셋 파이프라인)

## 범위
- 홈 소개 페이지 (서비스 소개, 바로가기 카드)
- 게시판·블로그 CRUD, 댓글
- 검색(모달), 테마 토글
- 수정/삭제는 1차 미구현 (익명 환경)
