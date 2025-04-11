class Project < ApplicationRecord
  belongs_to :user
  has_many :chat_sessions, dependent: :destroy
  has_one_attached :codebase # Active Storage for file uploads

  validates :name, presence: true
  validates :description, length: { maximum: 500 }
end
