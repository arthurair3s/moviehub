class TranslateMovieJob < ApplicationJob
  queue_as :default

  def perform(movie_id, target_locale)
    movie = Movie.find_by(id: movie_id)
    return unless movie.present?
    return if target_locale.to_s == "pt-BR"

    # Evita retradução se já existe cache
    existing_translation = movie.translations&.dig(target_locale.to_s)
    return if existing_translation.present?

    # Traduções via IA
    title_translated = Ai::TranslationService.new(
      movie.title, type: :title, target_locale: target_locale
    ).call

    synopsis_translated = Ai::TranslationService.new(
      movie.synopsis, type: :synopsis, target_locale: target_locale
    ).call

    # Salva no campo JSONB
    movie.store_translation(
      target_locale,
      title_translated: title_translated,
      synopsis_translated: synopsis_translated
    )

    Rails.logger.info("Tradução concluída para #{movie.title} -> #{target_locale}")
  rescue => e
    Rails.logger.error("Erro ao traduzir filme #{movie_id}: #{e.message}")
  end
end
