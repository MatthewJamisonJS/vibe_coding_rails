class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Redirect to the chat sessions page after sign-in
  def after_sign_in_path_for(resource)
    chat_sessions_path # Redirect to the ChatSessionsController#index
  end
end
