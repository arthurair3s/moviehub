class MoviesController < ApplicationController
  before_action :authenticate_user!, except: [ :index, :show ]
  before_action :set_movie, only: [ :show, :edit, :update, :destroy ]
  before_action :authorize_movie!, only: [ :edit, :update, :destroy ]

  def index
    @movies = Movie.all

    # --- FILTROS ---
    @movies = @movies.where(year: params[:year]) if params[:year].present?
    @movies = @movies.where(director: params[:director]) if params[:director].present?
    @movies = @movies.joins(:categories).where(categories: { id: params[:category_id] }) if params[:category_id].present?

    # --- BUSCA ---
    if params[:q].present?
      query = params[:q].strip
      @movies = @movies.where(
        "title ILIKE :q OR director ILIKE :q OR CAST(year AS TEXT) ILIKE :q",
        q: "%#{query}%"
      )
    end

    # --- ORDEM + PAGINAÇÃO ---
    @movies = @movies.recent.paginate(page: params[:page], per_page: 6)

    # --- DADOS AUXILIARES PARA O FRONT ---
    @categories = Category.all.order(:name)
    @years = Movie.distinct.order(year: :desc).pluck(:year)
    @directors = Movie.distinct.order(:director).pluck(:director)
  end

  def show
    # Já está sendo feito pelo before_action :set_movie
    # Rails.logger.info "=== SHOW ACTION CALLED ==="
    Rails.logger.info "Params: #{params.inspect}"
    Rails.logger.info "URL: #{request.url}"
    Rails.logger.info "Referer: #{request.referer}"
  end

  def new
    @movie = current_user.movies.build
  end

  def create
    @movie = current_user.movies.build(movie_params)
    if @movie.save
      redirect_to @movie, notice: "Filme cadastrado com sucesso!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @movie.update(movie_params)
      redirect_to @movie, notice: "Filme atualizado!"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @movie.destroy
    redirect_to movies_path, notice: "Filme removido."
  end

  private

  def set_movie
    @movie = Movie.find(params[:id])
  end

  def movie_params
    params.require(:movie).permit(:title, :synopsis, :year, :duration, :director, :poster, category_ids: [])
  end

  def authorize_movie!
    unless @movie.user == current_user
      redirect_to movies_path, alert: "Você não tem permissão para isso."
    end
  end
end
