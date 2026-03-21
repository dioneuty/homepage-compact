# 앱 전역 컨트롤러: 공통 HTTP/브라우저·캐시 동작 설정.
class ApplicationController < ActionController::Base
  # 최신 브라우저만 허용(webp·import map 등).
  allow_browser versions: :modern

  # importmap 변경 시 HTML 응답 etag가 무효화되도록 함.
  stale_when_importmap_changes
end
