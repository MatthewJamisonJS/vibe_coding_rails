class DestroyChatSessionJob < ApplicationJob
  queue_as :default

  def perform(chat_session_id)
    chat_session = ChatSession.find_by(id: chat_session_id)
    chat_session&.destroy
  end
end
# This job is responsible for destroying a ChatSession after a specified delay (72 hours).
# It finds the ChatSession by its ID and calls the `destroy` method on it.
# If the ChatSession is not found (e.g., it was already deleted), it simply does nothing.
# This ensures that the job does not raise an error if the ChatSession has already been removed.
# The job is queued in the default queue, and it will run after the specified delay.
# Note: Make sure to have the necessary error handling and logging in place
# in a production environment to track any issues with job execution.
# Ensure the job is enqueued correctly in your application
# and that your background job processor (like Sidekiq, Resque, etc.) is running.
# This job is designed to be run by a background job processor like Sidekiq or Resque.
# Ensure that your background job processor is configured correctly
# and running to execute this job after the specified delay.
