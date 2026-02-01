class User < ApplicationRecord
  has_many :discussions, dependent: :destroy
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable, :trackable

  validates :username, presence: true, uniqueness: true

  before_validation :titleize_username

  def titleize_username
    self.username = username.titleize
  end
end
