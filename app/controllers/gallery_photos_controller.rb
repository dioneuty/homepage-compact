# frozen_string_literal: true

# 갤러리 사진 단건·일괄 등록 및 CRUD.
class GalleryPhotosController < ApplicationController
  def index
    @gallery_photos = GalleryPhoto.order(created_at: :desc)
  end

  def show
    @gallery_photo = GalleryPhoto.find(params[:id])
  end

  def new
    @gallery_photo = GalleryPhoto.new
  end

  def create
    @gallery_photo = GalleryPhoto.new(gallery_photo_params)

    if @gallery_photo.save
      redirect_to gallery_photos_path, notice: "사진이 등록되었습니다."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @gallery_photo = GalleryPhoto.find(params[:id])
  end

  def update
    @gallery_photo = GalleryPhoto.find(params[:id])
    params_to_update = gallery_photo_params
    # 새 파일을 안 올리면 :image 키만 비어 있음 → 키 제거로 기존 첨부 유지(빈 파일로 덮어쓰지 않음)
    params_to_update.delete(:image) if params_to_update[:image].blank?

    if @gallery_photo.update(params_to_update)
      redirect_to gallery_photo_path(@gallery_photo), notice: "사진이 수정되었습니다."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @gallery_photo = GalleryPhoto.find(params[:id])
    @gallery_photo.destroy
    redirect_to gallery_photos_path, notice: "사진이 삭제되었습니다."
  end

  def bulk_new
  end

  def bulk_create
    # 다중 업로드 필드에서 파일만 모으고, 빈 슬롯은 제외.
    images = Array.wrap(params.dig(:gallery_photo, :images)).compact
    images.reject! { |f| !f.respond_to?(:original_filename) || f.original_filename.blank? }

    created = 0
    failed = 0

    images.each do |file|
      photo = GalleryPhoto.new(image: file)
      if photo.save
        created += 1
      else
        failed += 1
      end
    end

    notices = []
    notices << "#{created}개 사진이 등록되었습니다." if created.positive?
    notices << "#{failed}개 사진은 등록에 실패했습니다." if failed.positive?
    notices << "등록할 사진이 없습니다." if notices.empty?

    redirect_to gallery_photos_path, notice: notices.join(" ")
  end

  private

  def gallery_photo_params
    params.require(:gallery_photo).permit(:title, :caption, :image)
  end
end
