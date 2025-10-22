module CommentsHelper
  # =========================================================================
  # Helpers Específicos de Comentário
  # =========================================================================

  # Helper: display_comment_author
  # Propósito: Exibe o nome do autor do comentário formatado.
  def display_comment_author(comment)
    content_tag(:div, class: "flex items-center space-x-3") do
      # Avatar do usuário
      content_tag(:div, class: "w-8 h-8 bg-flame rounded-full flex items-center justify-center text-white text-sm font-bold") do
        comment.user.display_name[0].upcase
      end +
      # Nome e timestamp
      content_tag(:div) do
        content_tag(:p, comment.user.display_name, class: "font-semibold text-eerie-black") +
        content_tag(:p, comment_timestamp(comment), class: "text-xs text-timberwolf")
      end
    end
  end

  # Helper: comment_timestamp
  # Propósito: Exibe a data de criação do comentário formatada e amigável.
  def comment_timestamp(comment)
    time_ago_in_words(comment.created_at) + " atrás"
  end

  # Helper: comment_delete_button
  # Propósito: Botão de exclusão de comentário, visível apenas para o autor.
  def comment_delete_button(comment)
    # Retorna nil se o usuário não estiver logado ou não for o autor
    return unless user_signed_in? && current_user == comment.user

    button_to movie_comment_path(comment.movie, comment),
              method: :delete,
              data: {
                confirm: "Tem certeza que deseja excluir este comentário?",
                turbo_confirm: "Tem certeza que deseja excluir este comentário?"
              },
              class: "text-flame hover:text-red-700 text-sm font-medium transition-colors" do
      content_tag(:span, "Excluir")
    end
  end

  # Helper: comments_count_badge
  # Propósito: Mostra o número de comentários em um badge estilizado
  def comments_count_badge(movie)
    count = movie.comments.count
    return if count.zero?

    content_tag(:span, pluralize(count, "comentário"),
                class: "inline-flex items-center px-3 py-1 rounded-full text-sm font-medium bg-timberwolf text-eerie-black")
  end

  # Helper: no_comments_message
  # Propósito: Mensagem quando não há comentários
  def no_comments_message
    content_tag(:div, class: "text-center py-8 text-timberwolf") do
      content_tag(:p, "🎭 Nenhum comentário ainda...", class: "text-lg mb-2") +
      content_tag(:p, "Seja o primeiro a compartilhar sua opinião!", class: "text-sm")
    end
  end
end
