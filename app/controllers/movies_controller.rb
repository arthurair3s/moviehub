class MoviesController < ApplicationController
  before_action :authenticate_user!, except: [ :index, :show ]
  before_action :set_movie, only: [ :show, :edit, :update, :destroy ]
  before_action :authorize_movie!, only: [ :edit, :update, :destroy ]

  include Pagy::Backend

  def index
    # @pagy (o objeto de paginação)
    # @movies (a coleção de filmes paginada)
    @pagy, @movies = pagy(Movie.all, items: 6)
  end

  def show
    @movie = Movie.find(params[:id]) # <-- Você precisa desta linha!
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
    params.require(:movie).permit(:title, :synopsis, :year, :duration, :director)
  end

  def authorize_movie!
    unless @movie.user == current_user
      redirect_to movies_path, alert: "Você não tem permissão para isso."
    end
  end
end
