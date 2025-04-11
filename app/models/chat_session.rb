class ChatSession < ApplicationRecord
  belongs_to :user
  belongs_to :project

  validates :content, presence: true

  # Auto-destroy after 72 hours
  after_create_commit :schedule_destruction

  private

  def schedule_destruction
    DestroyChatSessionJob.set(wait: 72.hours).perform_later(self.id)
  end
end
