class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  # Associations
  has_many :movies, dependent: :nullify   # se user for apagado, mantém filmes (user_id = NULL)
  has_many :comments, dependent: :nullify

  # Validations
  validates :name, presence: true, length: { maximum: 100 }
  validates :email, presence: true, uniqueness: true

  # Convenience
  def display_name
    name.presence || email.split("@").first
  end
end
