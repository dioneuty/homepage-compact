module ApplicationHelper
  # data-thumb-srcs에 후보 URL들을 이어붙일 때 쓰는 구분자(URL 본문에 포함되면 안 됨)
  THUMB_SRC_SEP = "|||"

  # YouTube 썸네일: onerror·CDN 기본 썸네일(약 120×90) 감지 시 순차 폴백 후 로컬 SVG
  def youtube_thumbnail_image_tag(video)
    chain = [
      video.thumbnail_url,
      video.thumbnail_url_hq,
      video.thumbnail_fallback_url,
      asset_path("youtube_thumbnail_placeholder.svg")
    ]
    raise ArgumentError, "thumb URL cannot contain separator" if chain.any? { |u| u.include?(THUMB_SRC_SEP) }

    joined = chain.join(THUMB_SRC_SEP)
    # 인라인 JS: thumbSrcs·thumbIdx로 다음 후보 URL로 src 교체, 마지막이면 onerror 제거
    advance = "var u=el.dataset.thumbSrcs.split('#{THUMB_SRC_SEP}');var idx=+(el.dataset.thumbIdx||0);if(idx>=u.length-1){el.onerror=null;return;}el.dataset.thumbIdx=idx+1;el.src=u[idx+1];"
    # 로드 성공 후에도 해상도가 작으면(YouTube 기본 썸네일) 위 파이프라인으로 다음 후보 시도
    onload_js = "(function(el){if(el.naturalWidth>121||el.naturalHeight>91)return;#{advance}})(this)"
    # 로드 실패 시 동일 파이프라인으로 다음 후보 시도
    onerror_js = "(function(el){#{advance}})(this)"

    tag.img(
      src: chain.first,
      alt: video.title.presence || video.video_id,
      class: "w-full h-full object-cover",
      loading: "lazy",
      decoding: "async",
      data: { thumb_srcs: joined },
      onload: onload_js,
      onerror: onerror_js
    )
  end
end
