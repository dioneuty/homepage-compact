module ApplicationHelper
  # data-thumb-srcs에 후보 URL들을 이어붙일 때 쓰는 구분자(URL 본문에 포함되면 안 됨)
  THUMB_SRC_SEP = "|||"

  # 코인 시세: 24h 변동률(%) 표시
  def coin_change_cell(change)
    return tag.span("—", class: "text-gray-400 dark:text-gray-500") if change.nil?

    pct = change.to_f
    cls = {
      -1 => "text-red-600 dark:text-red-400",
      0 => "text-gray-600 dark:text-gray-400",
      1 => "text-emerald-600 dark:text-emerald-400"
    }[pct <=> 0]
    sign = pct.positive? ? "+" : ""
    tag.span("#{sign}#{number_with_precision(pct, precision: 2)}%", class: cls)
  end

  # 코인 시세: 7일 스파크라인(SVG만 사용, 추가 JS·차트 라이브러리 없음)
  def coin_sparkline_tag(prices)
    prices = Array(prices).map(&:to_f)
    return tag.span("—", class: "text-gray-400 dark:text-gray-500 text-xs") if prices.size < 2

    w = 100
    h = 32
    min_p, max_p = prices.minmax
    rng = (max_p - min_p).nonzero? || 1.0
    point_str = prices.each_with_index.map do |p, i|
      x = (i.to_f / (prices.length - 1)) * w
      y = h - ((p - min_p) / rng) * h
      "#{x.round(2)},#{y.round(2)}"
    end.join(" ")

    tag.svg(
      class: "w-28 h-8 text-blue-500 dark:text-blue-400 block ml-auto",
      viewBox: "0 0 #{w} #{h}",
      preserveAspectRatio: "none",
      role: "img",
      "aria-label": "최근 7일 가격 추세"
    ) do
      tag.polyline(
        fill: "none",
        stroke: "currentColor",
        "stroke-width": "1.25",
        "stroke-linecap": "round",
        "stroke-linejoin": "round",
        points: point_str
      )
    end
  end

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
