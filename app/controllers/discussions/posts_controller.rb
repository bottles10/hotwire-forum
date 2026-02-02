module Discussions
  class PostsController < ApplicationController
    before_action :authenticate_user!
    before_action :set_discussion

    def create
      @post = @discussion.posts.new(post_params)

      respond_to do |format|
        if @post.save
          format.html { redirect_to @discussion, notice: "Post successfully created!" }
        else
          format.turbo_stream
          format.html { render :new, status: :unprocessable_entity }
        end
      end
    end

    private

    def set_discussion
      @discussion = Discussion.find(params.expect(:discussion_id))
    end

    def post_params
      params.expect(post: [ :body ])
    end
  end
end
