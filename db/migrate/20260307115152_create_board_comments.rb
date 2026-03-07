class CreateBoardComments < ActiveRecord::Migration[8.1]
  def change
    create_table :board_comments do |t|
      t.references :board_post, null: false, foreign_key: true
      t.text :content
      t.string :author_name

      t.timestamps
    end
  end
end
