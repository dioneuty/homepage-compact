# 게시판 글에 대한 댓글(중첩 리소스).
class BoardCommentsController < ApplicationController
  def create
    @board_post = BoardPost.find(params[:board_post_id])
    @board_comment = @board_post.board_comments.build(board_comment_params)

    if @board_comment.save
      redirect_to @board_post, notice: "댓글이 작성되었습니다."
    else
      # 검증 실패 시 show 템플릿을 다시 그리기 위해 부모 글을 재조회.
      @board_post = BoardPost.find(params[:board_post_id])
      render "board_posts/show", status: :unprocessable_entity
    end
  end

  private

  def board_comment_params
    params.require(:board_comment).permit(:content, :author_name)
  end
end
