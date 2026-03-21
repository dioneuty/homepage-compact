# frozen_string_literal: true

require "net/http"
require "json"

# YouTube 11자 video_id 저장; 제목·존재 여부는 공식 oEmbed(JSON)로 확인
class YoutubeVideo < ApplicationRecord
  attr_accessor :youtube_url

  # watch/embed/short URL 및 youtu.be에서 11자 ID 캡처
  VIDEO_ID_REGEX = %r{
    (?:youtube\.com/(?:watch\?v=|embed/)|youtu\.be/)([a-zA-Z0-9_-]{11})
  }x

  validates :video_id, presence: true, uniqueness: true
  validates :video_id, format: { with: /\A[a-zA-Z0-9_-]{11}\z/, message: "는 11자 영상 ID여야 합니다" }
  validates :title, length: { maximum: 255 }, allow_blank: true

  class << self
    # URL 또는 순수 ID 문자열에서 video_id만 추출(실패 시 nil)
    def extract_video_id(url_or_id)
      return nil if url_or_id.blank?
      stripped = url_or_id.to_s.strip
      return stripped if stripped.match?(/\A[a-zA-Z0-9_-]{11}\z/)
      match = stripped.match(VIDEO_ID_REGEX)
      match ? match[1] : nil
    end

    # YouTube oEmbed(www.youtube.com/oembed) JSON 응답의 title만 사용
    def fetch_title_from_youtube(video_id)
      return nil if video_id.blank?
      uri = URI("https://www.youtube.com/oembed?url=https://www.youtube.com/watch?v=#{video_id}&format=json")
      # HTTPS GET; open/read 타임아웃으로 hang 방지
      response = Net::HTTP.start(uri.host, uri.port, use_ssl: true, open_timeout: 5, read_timeout: 5) do |http|
        http.get(uri.request_uri)
      end
      return nil unless response.is_a?(Net::HTTPSuccess)
      data = JSON.parse(response.body)
      data["title"].to_s.strip.presence
    rescue StandardError
      nil
    end

    # oEmbed가 404면 삭제·비공개 등으로 간주(네트워크 오류는 false)
    def invalid_on_youtube?(video_id)
      return false if video_id.blank?
      uri = URI("https://www.youtube.com/oembed?url=https://www.youtube.com/watch?v=#{video_id}&format=json")
      response = Net::HTTP.start(uri.host, uri.port, use_ssl: true, open_timeout: 5, read_timeout: 5) do |http|
        http.get(uri.request_uri)
      end
      response.is_a?(Net::HTTPNotFound)
    rescue StandardError
      false
    end
  end

  # img.youtube.com 정적 썸네일 CDN(없을 수 있음 → 폴백 URL과 함께 사용)
  def thumbnail_url
    "https://img.youtube.com/vi/#{video_id}/maxresdefault.jpg"
  end

  def thumbnail_url_hq
    "https://img.youtube.com/vi/#{video_id}/hqdefault.jpg"
  end

  def thumbnail_fallback_url
    "https://img.youtube.com/vi/#{video_id}/default.jpg"
  end

  # iframe src용 embed 주소
  def embed_url
    "https://www.youtube.com/embed/#{video_id}?autoplay=1"
  end
end
