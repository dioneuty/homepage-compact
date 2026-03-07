class CreateBoardPosts < ActiveRecord::Migration[8.1]
  def change
    create_table :board_posts do |t|
      t.string :title
      t.text :content
      t.string :author_name

      t.timestamps
    end
  end
end
