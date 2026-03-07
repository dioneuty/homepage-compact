class BlogComment < ApplicationRecord
  belongs_to :blog_post

  validates :content, presence: true
  validates :author_name, length: { maximum: 50 }, allow_blank: true
end
