class MoviesController < ApplicationController
  before_action :authenticate_user!, except: %i[index show]
  before_action :set_movie, only: %i[show edit update destroy]
  before_action :authorize_movie!, only: %i[edit update destroy]

  # Catálogo (área pública)
  def index
    @movies = Movie.all
    @movies = @movies.where(year: params[:year]) if params[:year].present?
    @movies = @movies.where(director: params[:director]) if params[:director].present?
    @movies = @movies.joins(:categories).where(categories: { id: params[:category_id] }) if params[:category_id].present?

    if params[:q].present?
      query = params[:q].strip
      @movies = @movies.where(
        "title ILIKE :q OR director ILIKE :q OR CAST(year AS TEXT) ILIKE :q",
        q: "%#{query}%"
      )
    end

    @movies = @movies.recent.paginate(page: params[:page], per_page: 6)
    @categories = Category.order(:name)
    @years = Movie.distinct.order(year: :desc).pluck(:year)
    @directors = Movie.distinct.order(:director).pluck(:director)
  end

  def show; end

  # CRUD autenticado
  def new
    @movie = current_user.movies.build
  end

  def create
    @movie = current_user.movies.build(movie_params)
    if @movie.save
      redirect_to @movie, notice: t("controllers.movies.created_success")
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    authorize_movie!

    # Garante tradução em inglês
    unless @movie.translations&.key?("en")
      TranslateMovieJob.perform_later(@movie.id, :en)
    end
  end

  def update
    if @movie.update(movie_params)
      redirect_to @movie, notice: t("controllers.movies.updated_success")
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @movie.destroy
    redirect_to movies_path, notice: t("controllers.movies.deleted_success")
  end

  # IA – Preenchimento automático de filmes
  def fetch_from_ai
    result = Ai::InfoFetcherService.new(params[:title]).call

    if result[:success]
      render json: result[:data], status: :ok
    elsif result[:warning]
      render json: { warning: true, message: result[:message] }, status: :ok
    else
      render json: { error: result[:error] }, status: :bad_request
    end
  end

  private

  def set_movie
    @movie = Movie.find(params[:id])
  end

  def movie_params
    params.require(:movie).permit(:title, :synopsis, :year, :duration, :director, :poster, category_ids: [])
  end

  def authorize_movie!
    return if @movie.user == current_user

    redirect_to movies_path, alert: t("controllers.movies.unauthorized")
  end
end
