class Movie < ApplicationRecord
  # --- Associações ---
  belongs_to :user
  has_many :comments, dependent: :destroy
  has_many :categories_movies, dependent: :destroy
  has_many :categories, through: :categories_movies

  has_one_attached :poster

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
  validates :title, :director, :year, :duration, presence: true
  validates :year, numericality: { only_integer: true, greater_than_or_equal_to: 1888 }
  validates :duration, numericality: { only_integer: true, greater_than: 0 }

  # --- Escopos (para organização e ordenação) ---
  scope :recent, -> { order(created_at: :desc) }
  scope :oldest, -> { order(created_at: :asc) }
  scope :search, ->(query) {
    where(
      "title ILIKE :q OR director ILIKE :q OR CAST(year AS TEXT) ILIKE :q",
      q: "%#{query}%"
    ) if query.present?
  }
end
