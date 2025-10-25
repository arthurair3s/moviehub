class Category < ApplicationRecord
  has_many :categories_movies, dependent: :destroy
  has_many :movies, through: :categories_movies

  validates :name, presence: true
  validates :key, presence: true, uniqueness: true

  def translated_name
    I18n.t("categories.#{name.parameterize(separator: '_')}", default: name)
  end
end
