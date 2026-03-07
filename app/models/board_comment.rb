class BoardComment < ApplicationRecord
  belongs_to :board_post

  validates :content, presence: true
  validates :author_name, length: { maximum: 50 }, allow_blank: true
end
