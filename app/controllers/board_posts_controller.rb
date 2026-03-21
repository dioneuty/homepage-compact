# 게시판 글 목록·작성·상세.
class BoardPostsController < ApplicationController
  def index
    @board_posts = BoardPost.order(created_at: :desc)

    # q + search_in(제목·본문·작성자 등)으로 부분 일치 검색.
    if params[:q].present?
      pattern = "%#{BoardPost.sanitize_sql_like(params[:q])}%"
      @board_posts = case params[:search_in]
      when "content"
        @board_posts.where("content LIKE ?", pattern)
      when "author_name"
        @board_posts.where("author_name LIKE ?", pattern)
      when "title_content"
        @board_posts.where("title LIKE ? OR content LIKE ?", pattern, pattern)
      else
        @board_posts.where("title LIKE ?", pattern)
      end
    end
  end

  def show
    @board_post = BoardPost.find(params[:id])
    @board_comment = BoardComment.new
  end

  def new
    @board_post = BoardPost.new
  end

  def create
    @board_post = BoardPost.new(board_post_params)

    if @board_post.save
      redirect_to @board_post, notice: "게시글이 작성되었습니다."
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def board_post_params
    params.require(:board_post).permit(:title, :content, :author_name)
  end
end
