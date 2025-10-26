class CommentsController < ApplicationController
  before_action :set_movie

  def create
    @comment = @movie.comments.build(comment_params)

    if user_signed_in?
      @comment.user = current_user
      @comment.anonymous_name = nil
    else
      @comment.user = nil

      # Impede criação de comentários anônimos sem nome
      if @comment.anonymous_name.blank?
        redirect_to @movie, alert: t("controllers.comments.name_required")
        return
      end
    end

    # Retorna feedback de sucesso ou erro com mensagens traduzidas
    if @comment.save
      redirect_to @movie, notice: t("controllers.comments.created_success")
    else
      redirect_to @movie, alert: t("controllers.comments.created_error", errors: @comment.errors.full_messages.join(", "))
    end
  end

  def destroy
    @comment = @movie.comments.find(params[:id])

    # Apenas o autor logado e não anônimo pode apagar o próprio comentário
    if can_destroy_comment?(@comment)
      @comment.destroy
      redirect_to @movie, notice: t("controllers.comments.deleted_success")
    else
      redirect_to @movie, alert: t("controllers.comments.delete_forbidden")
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
    # Confere se o comentário pertence ao usuário autenticado e se não é anônimo
    user_signed_in? && comment.user == current_user && !comment.anonymous?
  end
end
