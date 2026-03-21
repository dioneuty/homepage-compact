# 자유게시판 게시글에 달리는 댓글
class BoardComment < ApplicationRecord
  belongs_to :board_post

  validates :content, presence: true
  validates :author_name, length: { maximum: 50 }, allow_blank: true
end
