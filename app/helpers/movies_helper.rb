module MoviesHelper
  # =========================================================================
  # Helpers Específicos de Filme
  # =========================================================================


  # Helper: movie_card
  # Propósito: Gera um card completo para o filme na listagem
  def movie_card(movie)
    content_tag(:div, class: "card group hover:transform hover:-translate-y-1") do
      # Imagem do filme (placeholder por enquanto)
      content_tag(:div, class: "h-48 bg-gradient-to-br from-black-olive to-eerie-black flex items-center justify-center") do
        content_tag(:span, "🎬", class: "text-4xl opacity-70 group-hover:scale-110 transition-transform")
      end +
      # Conteúdo do card
      content_tag(:div, class: "p-6") do
        movie_link_title(movie) +
        movie_meta_data(movie) +
        content_tag(:p, truncate(movie.synopsis, length: 120), class: "text-eerie-black text-sm mb-4 leading-relaxed") +
        movie_card_footer(movie)
      end
    end
  end

  # Helper: movie_link_title
  # Propósito: Link para o título do filme no card
  def movie_link_title(movie)
    link_to movie_path(movie), class: "block mb-3" do
      content_tag(:h3, movie.title, class: "text-xl font-bold text-eerie-black hover:text-flame transition-colors")
    end
  end

  # Helper: movie_meta_data
  # Propósito: Exibe metadados formatados (diretor, duração e ano)
  def movie_meta_data(movie)
    content_tag(:div, class: "flex flex-wrap items-center gap-3 mb-3") do
      release_year_badge(movie.year) +
      content_tag(:span, "•", class: "text-timberwolf text-sm") +
      content_tag(:span, format_duration(movie.duration), class: "text-black-olive font-medium") +
      content_tag(:span, "•", class: "text-timberwolf text-sm") +
      content_tag(:span, movie.director, class: "text-flame font-semibold")
    end
  end

  # Helper: movie_card_footer
  # Propósito: Footer do card com autor e ações
  def movie_card_footer(movie)
    content_tag(:div, class: "flex items-center justify-between pt-4 border-t border-timberwolf") do
      content_tag(:div, class: "text-sm text-timberwolf") do
        "Por #{movie.user.display_name}"
      end +
      movie_actions_buttons(movie)
    end
  end

  # Helper: movie_actions_buttons
  # Propósito: Exibe botões de ação (Editar, Deletar) para o filme
  def movie_actions_buttons(movie)
    # Exibe botões apenas se o usuário for o criador do filme
    return unless user_signed_in? && current_user == movie.user

    content_tag(:div, class: "flex items-center space-x-2") do
      link_to("Editar", edit_movie_path(movie),
              class: "text-sm text-black-olive hover:text-flame transition-colors") +
      content_tag(:span, "•", class: "text-timberwolf") +
      button_to("Excluir", movie_path(movie),
                method: :delete,
                data: {
                  confirm: "Tem certeza que deseja excluir este filme?",
                  turbo_confirm: "Tem certeza que deseja excluir este filme?"
                },
                class: "text-sm text-black-olive hover:text-red-600 transition-colors")
    end
  end

  # Helper: format_duration
  # Propósito: Formata a duração do filme (minutos para horas)
  def format_duration(minutes)
    return "Duração não informada" if minutes.blank?

    hours = minutes / 60
    remaining_minutes = minutes % 60

    if hours.zero?
      "#{remaining_minutes}min"
    elsif remaining_minutes.zero?
      "#{hours}h"
    else
      "#{hours}h #{remaining_minutes}min"
    end
  end

  # Helper: movie_header
  # Propósito: Cabeçalho estilizado para a página de show do filme
  def movie_header(movie)
    content_tag(:div, class: "mb-8") do
      content_tag(:h1, movie.title, class: "text-4xl font-bold text-eerie-black mt-4 mb-2") +
      content_tag(:h1, movie.title, class: "text-4xl font-bold text-eerie-black mt-4 mb-2") +
      content_tag(:div, class: "flex flex-wrap items-center gap-4 text-sm text-timberwolf") do
        release_year_badge(movie.year) +
        content_tag(:span, format_duration(movie.duration)) +
        content_tag(:span, "•") +
        content_tag(:span, "Diretor: #{movie.director}") +
        content_tag(:span, "•") +
        content_tag(:span, "Postado por #{movie.user.display_name}")
      end
    end
  end

  # Helper: no_movies_message
  # Propósito: Mensagem quando não há filmes
  def no_movies_message
    content_tag(:div, class: "text-center py-12") do
      content_tag(:span, "🎭", class: "text-6xl mb-4 block") +
      content_tag(:h3, "Nenhum filme encontrado", class: "text-2xl font-bold text-eerie-black mb-2") +
      content_tag(:p, "Parece que o cinema está vazio...", class: "text-timberwolf mb-6") +
      (user_signed_in? ?
        link_to("Adicionar Primeiro Filme", new_movie_path, class: "btn-primary") :
        content_tag(:p, "Faça login para adicionar filmes!", class: "text-sm text-timberwolf"))
    end
  end
end
