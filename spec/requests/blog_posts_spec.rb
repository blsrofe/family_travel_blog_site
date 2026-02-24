require "rails_helper"

RSpec.describe "BlogPosts", type: :request do
  let!(:blog_post) do
    BlogPost.create!(
      title: "Existing trip",
      content: "We went somewhere amazing.",
      published_at: Time.current
    )
  end

  describe "GET /blog_posts" do
    it "returns a successful response" do
      get blog_posts_path
      expect(response).to have_http_status(:ok)
    end
  end

  describe "GET /blog_posts/:id" do
    it "shows a blog post" do
      get blog_post_path(blog_post)
      expect(response).to have_http_status(:ok)
      expect(response.body).to include("Existing trip")
    end
  end

  describe "GET /blog_posts/new" do
    it "renders the new post form" do
      get new_blog_post_path
      expect(response).to have_http_status(:ok)
    end
  end

  describe "POST /blog_posts" do
    it "creates a new blog post and redirects" do
      expect {
        post blog_posts_path, params: {
          blog_post: {
            title: "New trip",
            content: "Details about the trip"
          }
        }
      }.to change(BlogPost, :count).by(1)

      new_post = BlogPost.last
      expect(response).to redirect_to(blog_post_path(new_post))
      expect(new_post.title).to eq("New trip")
      expect(new_post.published_at).not_to be_nil
    end
  end

  describe "GET /blog_posts/:id/edit" do
    it "renders the edit form" do
      get edit_blog_post_path(blog_post)
      expect(response).to have_http_status(:ok)
    end
  end

  describe "PATCH /blog_posts/:id" do
    it "updates the blog post and redirects" do
      patch blog_post_path(blog_post), params: {
        blog_post: { title: "Updated title" }
      }

      expect(response).to redirect_to(blog_post_path(blog_post))
      blog_post.reload
      expect(blog_post.title).to eq("Updated title")
    end
  end

  describe "DELETE /blog_posts/:id" do
    it "deletes the blog post and redirects" do
      expect {
        delete blog_post_path(blog_post)
      }.to change(BlogPost, :count).by(-1)

      expect(response).to redirect_to(blog_posts_path)
    end
  end
end