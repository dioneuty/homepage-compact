# 익명 자유게시판 게시글
class BoardPost < ApplicationRecord
  has_many :board_comments, dependent: :destroy

  validates :title, presence: true
  validates :content, presence: true
  validates :author_name, length: { maximum: 50 }, allow_blank: true
end
