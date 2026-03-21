# 블로그 형식 글(게시판과 별도 도메인)
# published_at: 목록 정렬·공개 시각. 미입력 시 BlogPostsController#create에서 Time.current로 채움
class BlogPost < ApplicationRecord
  has_many :blog_comments, dependent: :destroy

  validates :title, presence: true
  validates :content, presence: true
  validates :author_name, length: { maximum: 50 }, allow_blank: true
end
