class Article < ApplicationRecord
  belongs_to :user

  # Validaciones
  validates :title, presence: true, length: { minimum: 5, maximum: 200 }
  validates :content, presence: true, length: { minimum: 10 }
end
