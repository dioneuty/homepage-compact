# frozen_string_literal: true

# Active Storage 이미지; 표시용은 variant(resize_to_fill)로 썸네일 생성
class GalleryPhoto < ApplicationRecord
  has_one_attached :image

  # 신규 생성 시에만 이미지 필수(수정 시 기존 파일 유지)
  validates :image, presence: true, on: :create
  validate :image_content_type
  validate :image_file_size

  ALLOWED_CONTENT_TYPES = %w[image/jpeg image/png image/webp image/gif].freeze
  MAX_FILE_SIZE = 10.megabytes

  def display_title
    title.presence || (image.attached? ? image.filename.to_s : "사진")
  end

  # 400×300으로 꽉 채움(crop); 미리보기 생성은 ImageMagick/libvips 등 처리기 필요
  def thumbnail_variant
    image.variant(resize_to_fill: [ 400, 300 ]) if image.attached?
  end

  # variant 실패 시(libvips/ImageMagick 미설치 등) 원본으로 폴백
  def thumbnail_for_display
    return nil unless image.attached?
    thumbnail_variant
  rescue StandardError
    image
  end

  private

  def image_content_type
    return unless image.attached?
    return if image.content_type.in?(ALLOWED_CONTENT_TYPES)
    errors.add(:image, "은 JPEG, PNG, WebP, GIF 형식만 업로드할 수 있습니다.")
  end

  def image_file_size
    return unless image.attached?
    return if image.byte_size <= MAX_FILE_SIZE
    errors.add(:image, "은 10MB 이하여야 합니다.")
  end
end
