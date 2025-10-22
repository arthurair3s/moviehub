# app/controllers/comments_controller.rb
class CommentsController < ApplicationController
  before_action :set_movie

  def create
    @comment = @movie.comments.build(comment_params)

    # Debug: veja o que está sendo passado
    puts "User signed in: #{user_signed_in?}"
    puts "Comment params: #{comment_params}"
    puts "Anonymous name: #{@comment.anonymous_name}"

    if user_signed_in?
      # Usuário logado - associa ao usuário atual
      @comment.user = current_user
      @comment.anonymous_name = nil  # Limpa o nome anônimo se existir
    else
      # Usuário anônimo - garante que user_id seja nil
      @comment.user = nil

      # Validação do nome anônimo
      if @comment.anonymous_name.blank?
        redirect_to @movie, alert: "Por favor, informe um nome para comentar."
        return
      end
    end

    if @comment.save
      redirect_to @movie, notice: "Comentário publicado com sucesso."
    else
      puts "Errors: #{@comment.errors.full_messages}" # Debug
      redirect_to @movie, alert: "Não foi possível publicar o comentário: #{@comment.errors.full_messages.join(', ')}"
    end
  end

  def destroy
    @comment = @movie.comments.find(params[:id])

    if can_destroy_comment?(@comment)
      @comment.destroy
      redirect_to @movie, notice: "Comentário removido com sucesso."
    else
      redirect_to @movie, alert: "Você não pode apagar este comentário."
    end
  end

  private

  def set_movie
    @movie = Movie.find(params[:movie_id])
  end

  def comment_params
    params.require(:comment).permit(:content, :anonymous_name)
  end

  def can_destroy_comment?(comment)
    # Usuário logado pode apagar seus próprios comentários
    return true if user_signed_in? && comment.user == current_user

    # Qualquer um pode apagar comentários anônimos
    return true if comment.anonymous?

    false
  end
end
