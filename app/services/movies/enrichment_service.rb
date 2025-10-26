module Movies
  class EnrichmentService
    def initialize(movie)
      @movie = movie
    end

    def call
      # 1) Se faltar sinopse, peça uma sinopse em PT-BR baseada no título/ano
      if @movie.synopsis.blank?
        @movie.synopsis = ask_ai_for_synopsis(@movie.title, @movie.year)
      end

      # 2) Se faltarem categorias, peça 1-2 categorias existentes no sistema
      if @movie.categories.empty?
        suggested_names = ask_ai_for_categories(@movie.title, @movie.synopsis)
        attach_existing_categories(suggested_names)
      end

      @movie
    end

    private

    def ask_ai_for_synopsis(title, year)
      # Chame seu cliente OpenAI já configurado.
      # Retorne apenas texto. Mantenha timeouts, resiliência e custo sob controle (gpt-4o-mini / gpt-4.1-mini etc)
      "Sinopse gerada automaticamente para #{title} (#{year})."
    end

    def ask_ai_for_categories(title, synopsis)
      # Retorne array de strings já mapeadas ao seu domínio
      # Ex.: ["Ação", "Aventura"]
      []
    end

    def attach_existing_categories(names)
      Array(names).each do |name|
        cat = Category.find_by("LOWER(name) = ?", name.to_s.downcase.strip)
        @movie.categories << cat if cat
      end
    end
  end
end
