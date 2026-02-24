class BlogPostsController < ApplicationController
    def index
        @blog_posts = BlogPost.order(published_at: :desc).limit(6)
    end

    def show
        @blog_post = BlogPost.find(params[:id])
    end

    def new
        @blog_post = BlogPost.new
    end

    def create
        @blog_post = BlogPost.new(blog_post_params)
        @blog_post.published_at = Time.current
        if @blog_post.save
            redirect_to @blog_post, notice: "Post was successfully created."
        else
            render :new, status: :unprocessable_entity
        end
    end

    def edit
        @blog_post = BlogPost.find(params[:id])
    end

    def update
        @blog_post = BlogPost.find(params[:id])
        if @blog_post.update(blog_post_params)
            redirect_to @blog_post, notice: "Post was successfully updated."
        else
            render :edit, status: :unprocessable_entity
        end
    end

    def destroy
        @blog_post = BlogPost.find(params[:id])
        @blog_post.destroy
        redirect_to blog_posts_path, notice: "Post was successfully deleted."
    end

    private

    def blog_post_params
        params.require(:blog_post).permit(:title, :content, :published_at)
    end

end