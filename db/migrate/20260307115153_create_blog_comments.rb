class CreateBlogComments < ActiveRecord::Migration[8.1]
  def change
    create_table :blog_comments do |t|
      t.references :blog_post, null: false, foreign_key: true
      t.text :content
      t.string :author_name

      t.timestamps
    end
  end
end
