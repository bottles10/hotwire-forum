# To deliver this notification:
#
# NewPostNotifier.with(record: @post, message: "New post").deliver(User.all)

class NewPostNotifier < ApplicationNotifier
  # Add your delivery methods
  #
  deliver_by :email do |config|
    config.mailer = "UserMailer"
    config.method = "new_post_notifier"
    config.params = -> {
    {
      user: recipient,
      post: record
    }
  }
  end
  #
  # bulk_deliver_by :slack do |config|
  #   config.url = -> { Rails.application.credentials.slack_webhook_url }
  # end
  #
  # deliver_by :custom do |config|
  #   config.class = "MyDeliveryMethod"
  # end

  # Add required params
  #
  # required_param :record

  # def message(recipient)
  #   "new Post in: #{params[:foo]}"
  # end
  #
  # def message(recipient)
  #   "new Post in: #{params[:post].discussion.name}"
  # end

  # def url
  #   discussion_path(params[:post].discussion)
  # end

  notification_methods do
    def message
      "#{record.discussion.name}"
    end

    def url
      discussion_path(record.discussion)
    end
  end

  # Compute recipients without having to pass them in
  #
  # recipients do
  #   params[:record].thread.all_authors
  # end
end
