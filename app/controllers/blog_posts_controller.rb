# 블로그 글 목록·작성·상세.
class BlogPostsController < ApplicationController
  def index
    @blog_posts = BlogPost.order(published_at: :desc, created_at: :desc)

    # q + search_in으로 부분 일치 검색(게시판과 동일 패턴).
    if params[:q].present?
      pattern = "%#{BlogPost.sanitize_sql_like(params[:q])}%"
      @blog_posts = case params[:search_in]
      when "content"
        @blog_posts.where("content LIKE ?", pattern)
      when "author_name"
        @blog_posts.where("author_name LIKE ?", pattern)
      when "title_content"
        @blog_posts.where("title LIKE ? OR content LIKE ?", pattern, pattern)
      else
        @blog_posts.where("title LIKE ?", pattern)
      end
    end
  end

  def show
    @blog_post = BlogPost.find(params[:id])
    @blog_comment = BlogComment.new
  end

  def new
    @blog_post = BlogPost.new
  end

  def create
    @blog_post = BlogPost.new(blog_post_params)
    # published_at 미입력 시 즉시 공개 시각으로 둠.
    @blog_post.published_at ||= Time.current

    if @blog_post.save
      redirect_to @blog_post, notice: "글이 작성되었습니다."
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def blog_post_params
    params.require(:blog_post).permit(:title, :content, :author_name, :published_at)
  end
end
