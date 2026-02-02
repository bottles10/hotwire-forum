class DiscussionsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_discussion, only: %i[ show edit update destroy ]

  def index
    @discussions = Discussion.includes(:category).order(updated_at: :desc)
  end

  def show
    @posts = @discussion.posts.includes([:rich_text_body]).includes(:user).order(created_at: :asc)
    @new_post = @discussion.posts.new
  end

  def new
    @discussion = Discussion.new
    @discussion.posts.new
  end

  def create
    @discussion = Discussion.new(discussion_params)

    respond_to do |format|
      if @discussion.save
        format.html { redirect_to @discussion, notice: "Discussion successfully created!" }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def edit
  end

  def update
    respond_to do |format|
      if @discussion.update(discussion_params)
        @discussion.broadcast_replace(partial: "discussions/header", locals: {discussion: @discussion})
        format.html { redirect_to @discussion, notice: "Discussion successfully updated!"}
      else
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @discussion.destroy!
    redirect_to discussions_path, notice: "Discussion successfully removed!"
  end

  private

  def set_discussion
    @discussion = Discussion.find(params.expect(:id))
  end

  def discussion_params
    params.expect(discussion: [ :name, :pinned, :closed, :category_id, posts_attributes: :body ])
  end
end
