# frozen_string_literal: true

# YouTube 영상 목록·단건/일괄 등록·수정·삭제 및 무효 영상 정리.
class YoutubeVideosController < ApplicationController
  def index
    @youtube_videos = YoutubeVideo.order(created_at: :desc)
    # 제목이 비어 있으면 YouTube에서 제목을 가져와 저장(목록 표시용).
    @youtube_videos.each do |video|
      next if video.title.present?
      title = YoutubeVideo.fetch_title_from_youtube(video.video_id)
      video.update_column(:title, title) if title.present?
    end
  end

  def new
    @youtube_video = YoutubeVideo.new
  end

  def create
    video_id = YoutubeVideo.extract_video_id(params[:youtube_video][:youtube_url])
    title = YoutubeVideo.fetch_title_from_youtube(video_id) if video_id.present?
    @youtube_video = YoutubeVideo.new(video_id: video_id, title: title)

    if video_id.blank?
      @youtube_video.errors.add(:youtube_url, "올바른 YouTube URL 또는 영상 ID를 입력해 주세요.")
      render :new, status: :unprocessable_entity
    elsif @youtube_video.save
      redirect_to youtube_videos_path, notice: "영상이 등록되었습니다."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @youtube_video = YoutubeVideo.find(params[:id])
    @youtube_video.youtube_url = "https://www.youtube.com/watch?v=#{@youtube_video.video_id}"
  end

  def update
    @youtube_video = YoutubeVideo.find(params[:id])
    url_param = params[:youtube_video][:youtube_url].to_s.strip

    if url_param.present?
      video_id = YoutubeVideo.extract_video_id(url_param)
      if video_id.blank?
        @youtube_video.errors.add(:youtube_url, "올바른 YouTube URL 또는 영상 ID를 입력해 주세요.")
        render :edit, status: :unprocessable_entity
        return
      end
      @youtube_video.video_id = video_id
      @youtube_video.title = YoutubeVideo.fetch_title_from_youtube(video_id)
    end

    if @youtube_video.save
      redirect_to youtube_videos_path, notice: "영상이 수정되었습니다."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @youtube_video = YoutubeVideo.find(params[:id])
    @youtube_video.destroy
    redirect_to youtube_videos_path, notice: "영상이 삭제되었습니다."
  end

  def bulk_new
  end

  def bulk_create
    raw_input = params[:youtube_video][:youtube_urls].to_s.strip
    # 줄바꿈·쉼표로 구분된 URL/ID 목록을 한 줄씩 파싱.
    lines = raw_input.split(/[\n,]+/).map(&:strip).reject(&:blank?)

    valid_extractions = lines.filter_map { |line| YoutubeVideo.extract_video_id(line) }
    video_ids = valid_extractions.uniq
    existing_ids = YoutubeVideo.where(video_id: video_ids).pluck(:video_id)
    # DB에 없는 video_id만 신규 생성(나머지는 플래시로 집계).
    new_ids = video_ids - existing_ids

    new_ids.each do |video_id|
      title = YoutubeVideo.fetch_title_from_youtube(video_id)
      YoutubeVideo.create!(video_id: video_id, title: title)
    end

    skipped_duplicates = valid_extractions.size - video_ids.size
    skipped_existing = (video_ids & existing_ids).size
    invalid_count = lines.size - valid_extractions.size

    notices = []
    notices << "#{new_ids.size}개 영상이 등록되었습니다." if new_ids.any?
    notices << "이미 등록된 영상 #{skipped_existing}개는 건너뛰었습니다." if skipped_existing.positive?
    notices << "중복 입력 #{skipped_duplicates}개는 제외했습니다." if skipped_duplicates.positive?
    notices << "올바르지 않은 URL #{invalid_count}개는 무시했습니다." if invalid_count.positive?
    notices << "등록할 수 있는 영상이 없습니다." if notices.empty?

    redirect_to youtube_videos_path, notice: notices.join(" ")
  end

  # YouTube에서 더 이상 유효하지 않은 영상 레코드를 일괄 삭제.
  def cleanup_invalid
    deleted = 0
    YoutubeVideo.find_each do |video|
      if YoutubeVideo.invalid_on_youtube?(video.video_id)
        video.destroy
        deleted += 1
      end
    end
    notice = deleted.positive? ? "유효하지 않은 영상 #{deleted}개를 삭제했습니다." : "삭제할 유효하지 않은 영상이 없습니다."
    redirect_to youtube_videos_path, notice: notice
  end

  private

  def youtube_video_params
    params.require(:youtube_video).permit(:youtube_url, :youtube_urls)
  end
end
