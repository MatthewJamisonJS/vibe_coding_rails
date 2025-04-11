require "test_helper"

class ChatSessionTest < ActiveSupport::TestCase
  test "should not save chat session without content" do
    chat_session = ChatSession.new(user: users(:one), project: projects(:one))
    assert_not chat_session.save, "Saved the chat session without content"
  end

  test "should schedule destruction after creation" do
    chat_session = ChatSession.create!(
      user: users(:one),
      project: projects(:one),
      content: "Test content"
    )
    assert_enqueued_with(job: DestroyChatSessionJob, args: [ chat_session.id ]) do
      chat_session.run_callbacks(:create)
    end
  end
end
# Ensure the test database is cleaned up after each test
class ActiveSupport::TestCase
  teardown do
    ChatSession.destroy_all
    # Optionally clear any other related data if necessary
  end
end
# This ensures that the test database is cleaned up after each test run.
# This is important to avoid side effects between tests, especially when testing
# background jobs or any persistent data. The `teardown` method is called after
# each test method runs, ensuring that any created `ChatSession` records are
# removed from the database. This keeps the test environment clean and prevents
# tests from interfering with each other.
