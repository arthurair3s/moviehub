module Ai
  class TranslationService
    attr_reader :text, :type, :target_locale

    def initialize(text, type: :generic, target_locale:)
      @text = text
      @type = type
      @target_locale = target_locale
    end

    def call
      return text if target_locale == :pt || text.blank?

      cache_key = "translation:#{type}:#{Digest::SHA1.hexdigest(text)}:#{target_locale}"

      Rails.cache.fetch(cache_key, expires_in: 30.days) do
        translate_with_openai
      end
    end

    private

    def translate_with_openai
      client = OpenAI::Client.new(access_token: ENV["OPENAI_API_KEY"])

      prompt = <<~PROMPT
        Você é um tradutor especializado em títulos e descrições de filmes.

        Traduza o seguinte #{type == :title ? "título" : "texto da sinopse"} para o idioma #{@target_locale.to_s.upcase}.
        A tradução deve ser NATURAL, fluida e CULTURALMENTE adequada para o público do país de destino.

        Mantenha o contexto cinematográfico e, se necessário, adapte como o título do filme seria lançado nesse país.

        Texto original:
        "#{text}"

        Retorne apenas o texto traduzido, sem aspas, sem comentários.
      PROMPT

      response = client.chat(
        parameters: {
          model: "gpt-4o-mini",
          messages: [
            { role: "system", content: "Você é um tradutor de filmes e títulos para o mercado internacional." },
            { role: "user", content: prompt }
          ],
          temperature: 0.6
        }
      )

      response.dig("choices", 0, "message", "content")&.strip || text
    rescue => e
      Rails.logger.error("Erro na tradução com IA: #{e.message}")
      text
    end
  end
end
