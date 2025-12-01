class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  # Enum para los roles: user (0), moderator (1), admin (2)
  enum :role, { user: 0, moderator: 1, admin: 2 }, default: :user

  # Relación con artículos
  has_many :articles, dependent: :destroy
end
