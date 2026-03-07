class RemoveTitleFromYoutubeVideos < ActiveRecord::Migration[8.1]
  def change
    remove_column :youtube_videos, :title, :string
  end
end
