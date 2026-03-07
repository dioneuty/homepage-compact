# frozen_string_literal: true

class YoutubeVideosController < ApplicationController
  def index
    @youtube_videos = YoutubeVideo.order(created_at: :desc)
  end

  def new
    @youtube_video = YoutubeVideo.new
  end

  def create
    video_id = YoutubeVideo.extract_video_id(params[:youtube_video][:youtube_url])
    @youtube_video = YoutubeVideo.new(video_id: video_id, title: youtube_video_params[:title])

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
    end

    @youtube_video.title = youtube_video_params[:title]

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

  private

  def youtube_video_params
    params.require(:youtube_video).permit(:youtube_url, :title)
  end
end
