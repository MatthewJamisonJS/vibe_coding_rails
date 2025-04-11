class ChatSessionsController < ApplicationController
  before_action :authenticate_user!

  def index
    @chat_sessions = current_user.chat_sessions.includes(:messages)
  end

  def create
    @chat_session = current_user.chat_sessions.new(chat_session_params)

    if @chat_session.save
      GetAiResponseJob.perform_later(@chat_session.id, @chat_session.content)
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to chat_sessions_path, notice: "Chat session created successfully." }
      end
    else
      render :index, status: :unprocessable_entity
    end
  end

  private

  def chat_session_params
    params.require(:chat_session).permit(:content)
  end
end
# Ensure the ChatSessionsController is properly set up to handle Turbo Streams
