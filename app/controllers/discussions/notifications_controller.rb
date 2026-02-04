module Discussions
  class NotificationsController < ApplicationController
    before_action :authenticate_user!
    before_action :set_discussion

    def index
      @notifications = Current.user.notifications.includes(event: :record)
    end
    def create
      @discussion.toggle_subscription(Current.user)
      redirect_to @discussion
    end


    private

    def set_discussion
      @discussion = Discussion.find(params.expect(:discussion_id))
    end
  end
end
