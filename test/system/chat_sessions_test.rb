require "application_system_test_case"

class ChatSessionsTest < ApplicationSystemTestCase
  test "user can send a message and see AI response" do
    visit new_chat_session_path

    fill_in "chat_session_content", with: "What is the purpose of a Rails controller?"
    click_on "Send"

    assert_selector ".message", text: "You: What is the purpose of a Rails controller?"
    assert_selector ".ai-response", text: "In Ruby on Rails, a controller plays a pivotal role..."
  end
end
