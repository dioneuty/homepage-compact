# 블로그 글에 대한 댓글(중첩 리소스).
class BlogCommentsController < ApplicationController
  def create
    @blog_post = BlogPost.find(params[:blog_post_id])
    @blog_comment = @blog_post.blog_comments.build(blog_comment_params)

    if @blog_comment.save
      redirect_to @blog_post, notice: "댓글이 작성되었습니다."
    else
      # 검증 실패 시 show 템플릿 재렌더를 위해 부모 글 재조회.
      @blog_post = BlogPost.find(params[:blog_post_id])
      render "blog_posts/show", status: :unprocessable_entity
    end
  end

  private

  def blog_comment_params
    params.require(:blog_comment).permit(:content, :author_name)
  end
end
