class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :projects, dependent: :destroy
  has_many :chat_sessions, dependent: :destroy

  def role
    case read_attribute(:role)
    when 0 then "user"
    when 1 then "admin"
    end
  end

  def role_user?
    role == "user"
  end

  def role_admin?
    role == "admin"
  end
end
