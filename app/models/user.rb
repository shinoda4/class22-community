class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  has_many :posts

  validates :username, format: {
    with: /\A[a-zA-Z0-9]+\z/,
    message: "只能包含英文字母"
  }
  def active_for_authentication?
    super && approved?
  end

  def inactive_message
    approved? ? super : "not_approved"
  end
end
