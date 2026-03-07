# frozen_string_literal: true

require "test_helper"

class YoutubeVideoTest < ActiveSupport::TestCase
  test "extracts video_id from youtube.com URL" do
    assert_equal "dQw4w9WgXcQ", YoutubeVideo.extract_video_id("https://www.youtube.com/watch?v=dQw4w9WgXcQ")
  end

  test "extracts video_id from youtu.be URL" do
    assert_equal "dQw4w9WgXcQ", YoutubeVideo.extract_video_id("https://youtu.be/dQw4w9WgXcQ")
  end

  test "extracts video_id from embed URL" do
    assert_equal "dQw4w9WgXcQ", YoutubeVideo.extract_video_id("https://www.youtube.com/embed/dQw4w9WgXcQ")
  end

  test "returns raw string when it is already a video_id" do
    assert_equal "dQw4w9WgXcQ", YoutubeVideo.extract_video_id("dQw4w9WgXcQ")
  end

  test "returns nil for invalid URL" do
    assert_nil YoutubeVideo.extract_video_id("https://example.com/not-youtube")
    assert_nil YoutubeVideo.extract_video_id("")
    assert_nil YoutubeVideo.extract_video_id(nil)
  end

  test "validates video_id presence and format" do
    video = YoutubeVideo.new(video_id: "abc")
    assert_not video.valid?
    assert_includes video.errors[:video_id], "는 11자 영상 ID여야 합니다"
  end

  test "valid record" do
    video = YoutubeVideo.new(video_id: "dQw4w9WgXcQ", title: "Test")
    assert video.valid?
  end
end
