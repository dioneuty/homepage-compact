# frozen_string_literal: true

class YoutubeVideo < ApplicationRecord
  attr_accessor :youtube_url

  VIDEO_ID_REGEX = %r{
    (?:youtube\.com/(?:watch\?v=|embed/)|youtu\.be/)([a-zA-Z0-9_-]{11})
  }x

  validates :video_id, presence: true, uniqueness: true
  validates :video_id, format: { with: /\A[a-zA-Z0-9_-]{11}\z/, message: "는 11자 영상 ID여야 합니다" }
  validates :title, length: { maximum: 255 }, allow_blank: true

  class << self
    def extract_video_id(url_or_id)
      return nil if url_or_id.blank?
      stripped = url_or_id.to_s.strip
      return stripped if stripped.match?(/\A[a-zA-Z0-9_-]{11}\z/)
      match = stripped.match(VIDEO_ID_REGEX)
      match ? match[1] : nil
    end
  end

  def thumbnail_url
    "https://img.youtube.com/vi/#{video_id}/maxresdefault.jpg"
  end

  def thumbnail_fallback_url
    "https://img.youtube.com/vi/#{video_id}/default.jpg"
  end

  def embed_url
    "https://www.youtube.com/embed/#{video_id}?autoplay=1"
  end
end
