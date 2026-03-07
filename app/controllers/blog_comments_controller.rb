class BlogCommentsController < ApplicationController
  def create
    @blog_post = BlogPost.find(params[:blog_post_id])
    @blog_comment = @blog_post.blog_comments.build(blog_comment_params)

    if @blog_comment.save
      redirect_to @blog_post, notice: "댓글이 작성되었습니다."
    else
      @blog_post = BlogPost.find(params[:blog_post_id])
      render "blog_posts/show", status: :unprocessable_entity
    end
  end

  private

  def blog_comment_params
    params.require(:blog_comment).permit(:content, :author_name)
  end
end
