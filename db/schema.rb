# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_03_07_131734) do
  create_table "blog_comments", force: :cascade do |t|
    t.string "author_name"
    t.integer "blog_post_id", null: false
    t.text "content"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["blog_post_id"], name: "index_blog_comments_on_blog_post_id"
  end

  create_table "blog_posts", force: :cascade do |t|
    t.string "author_name"
    t.text "content"
    t.datetime "created_at", null: false
    t.datetime "published_at"
    t.string "title"
    t.datetime "updated_at", null: false
  end

  create_table "board_comments", force: :cascade do |t|
    t.string "author_name"
    t.integer "board_post_id", null: false
    t.text "content"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["board_post_id"], name: "index_board_comments_on_board_post_id"
  end

  create_table "board_posts", force: :cascade do |t|
    t.string "author_name"
    t.text "content"
    t.datetime "created_at", null: false
    t.string "title"
    t.datetime "updated_at", null: false
  end

  create_table "youtube_videos", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "title"
    t.datetime "updated_at", null: false
    t.string "video_id", null: false
    t.index ["video_id"], name: "index_youtube_videos_on_video_id", unique: true
  end

  add_foreign_key "blog_comments", "blog_posts"
  add_foreign_key "board_comments", "board_posts"
end
