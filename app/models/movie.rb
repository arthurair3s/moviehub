# app/models/movie.rb
class Movie < ApplicationRecord
  # --- Associações ---
  belongs_to :user
  has_many :comments, dependent: :destroy

  # --- Validações ---
  validates :title, presence: true, length: { maximum: 255 }
  validates :director, presence: true
  validates :year, presence: true, numericality: {
    only_integer: true,
    greater_than_or_equal_to: 1888,
    less_than_or_equal_to: Time.current.year
  }
  validates :duration, presence: true, numericality: { only_integer: true, greater_than: 0 }
  validates :synopsis, length: { maximum: 2000 }, allow_blank: true

  # --- Escopos (para organização e ordenação) ---
  scope :recent, -> { order(created_at: :desc) }
  scope :oldest, -> { order(created_at: :asc) }

  # --- Paginação (Pagy) ---
  # handled in controller, ex: pagy(Movie.recent)
end
