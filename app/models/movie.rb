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
  validates :year,
            presence: true,
            numericality: {
              only_integer: true,
              greater_than_or_equal_to: 1888,
              less_than_or_equal_to: Time.current.year
            }
  validates :duration,
            presence: true,
            numericality: { only_integer: true, greater_than: 0 }
  validates :synopsis, length: { maximum: 2000 }, allow_blank: true

  # --- Escopos ---
  scope :recent, -> { order(created_at: :desc) }

  scope :search, ->(query, locale) {
    return all if query.blank?

    query = "%#{query.strip}%"

    # Busca adaptada conforme o idioma atual (usa traduções quando aplicável)
    if locale == "pt-BR"
      where(
        "title ILIKE :q OR director ILIKE :q OR CAST(year AS TEXT) ILIKE :q",
        q: query
      )
    else
      where(
        "(translations -> :locale ->> 'title') ILIKE :q OR director ILIKE :q OR CAST(year AS TEXT) ILIKE :q",
        q: query,
        locale: locale
      )
    end
  }

  # --- Métodos de Tradução ---
  def translated(locale = I18n.locale)
    translations&.dig(locale.to_s) || {}
  end

  def translated_title(locale = I18n.locale)
    translated(locale)["title"] || title
  end

  def translated_synopsis(locale = I18n.locale)
    translated(locale)["synopsis"] || synopsis
  end

  # --- Atualiza o campo JSONB com a tradução fornecida ---
  def store_translation(locale, title_translated:, synopsis_translated:)
    self.translations ||= {}
    self.translations[locale.to_s] = {
      "title" => title_translated,
      "synopsis" => synopsis_translated
    }
    save!
  end

  # --- Cria automaticamente a tradução em inglês após o registro ---
  after_create_commit -> { TranslateMovieJob.perform_later(id, :en) }
end
