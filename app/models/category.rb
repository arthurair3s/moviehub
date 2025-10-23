class Category < ApplicationRecord
  has_many :categories_movies, dependent: :destroy
  has_many :movies, through: :categories_movies

  validates :name, presence: true, uniqueness: true, length: { maximum: 100 }
end
