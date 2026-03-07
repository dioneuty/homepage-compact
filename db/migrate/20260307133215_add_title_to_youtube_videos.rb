class AddTitleToYoutubeVideos < ActiveRecord::Migration[8.1]
  def change
    add_column :youtube_videos, :title, :string
  end
end
