class BlogPost < ApplicationRecord
  has_many :blog_comments, dependent: :destroy

  validates :title, presence: true
  validates :content, presence: true
  validates :author_name, length: { maximum: 50 }, allow_blank: true
end
