module Ai
  class InfoFetcherService
    attr_reader :title, :normalized_title, :movie_data, :error_message

    def initialize(title)
      @title = title.to_s.strip
      @normalized_title = normalize_title(@title)
    end

    def call
      return error_response(:title_blank) if title.blank?

      existing_movie = find_existing_movie
      return existing_movie_response(existing_movie) if existing_movie

      fetch_movie_info_from_ai
    rescue JSON::ParserError
      error_response(:invalid_json)
    rescue => e
      Rails.logger.error("Erro na integração com IA: #{e.message}")
      error_response(:error, e.message)
    end

    private

    def normalize_title(title)
      title.split.map.with_index do |word, i|
        if i.positive? && %w[de da do dos das em e a o].include?(word.downcase)
          word.downcase
        else
          word.capitalize
        end
      end.join(" ")
    end

    def find_existing_movie
      Movie.find_by("LOWER(title) = ?", normalized_title.downcase)
    end

    def fetch_movie_info_from_ai
      client = OpenAI::Client.new(access_token: ENV["OPENAI_API_KEY"])

      prompt = <<~PROMPT
        Gere as informações de um filme chamado "#{normalized_title}".
        Retorne os dados **no formato JSON** com os seguintes campos:
        {
          "sinopse": "descrição breve em português contendo de 300 a 400 caracteres",
          "ano": número inteiro representando o ano de lançamento real do filme,
          "duracao": número inteiro com a duração aproximada em minutos,
          "diretor": "Nome do diretor"
        }
        Não adicione texto antes nem depois do JSON.
      PROMPT

      response = client.chat(
        parameters: {
          model: "gpt-4o-mini",
          messages: [
            { role: "system", content: "Você é um assistente especializado em filmes." },
            { role: "user", content: prompt }
          ],
          temperature: 0.7
        }
      )

      raw_text = response.dig("choices", 0, "message", "content")
      @movie_data = JSON.parse(raw_text)
      success_response(@movie_data.merge(title: normalized_title))
    end

    # Helper methods de resposta
    def success_response(data)
      { success: true, data: data }
    end

    def existing_movie_response(movie)
      {
        success: false,
        warning: true,
        message: I18n.t("controllers.movies.ai.already_exists"),
        data: {
          movie_id: movie.id,
          title: movie.title
        }
      }
    end

    def error_response(key, message = nil)
      {
        success: false,
        error: I18n.t("controllers.movies.ai.#{key}", message: message)
      }
    end
  end
end
