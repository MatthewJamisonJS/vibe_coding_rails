class GetAiResponseJob < ApplicationJob
  queue_as :default

  def perform(chat_session_id, user_prompt)
    # Fetch the chat session
    chat_session = ChatSession.find(chat_session_id)

    # Call the AppchatFunctionService to get the AI response
    service = AppchatFunctionService.new(chat_session)
    response = service.run(user_prompt)

    # Save the AI's response as a message
    chat_session.messages.create!(role: "assistant", content: response)

    # Update the chat context with the new context from the AI
    chat_session.update!(content: response)
  end
end
