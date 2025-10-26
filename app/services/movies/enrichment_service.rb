module Movies
  class EnrichmentService
    def initialize(movie)
      @movie = movie
    end

    def call
      # Gera sinopse automaticamente caso esteja ausente
      if @movie.synopsis.blank?
        @movie.synopsis = ask_ai_for_synopsis(@movie.title, @movie.year)
      end

      # Associa categorias sugeridas apenas se o filme não possuir nenhuma
      if @movie.categories.empty?
        suggested_names = ask_ai_for_categories(@movie.title, @movie.synopsis)
        attach_existing_categories(suggested_names)
      end

      @movie
    end

    private

    def ask_ai_for_synopsis(title, year)
      "Sinopse gerada automaticamente para #{title} (#{year})."
    end

    def ask_ai_for_categories(title, synopsis)
      []
    end

    def attach_existing_categories(names)
      # Relaciona categorias já existentes no banco, caso coincidam com as sugeridas
      Array(names).each do |name|
        cat = Category.find_by("LOWER(name) = ?", name.to_s.downcase.strip)
        @movie.categories << cat if cat
      end
    end
  end
end
