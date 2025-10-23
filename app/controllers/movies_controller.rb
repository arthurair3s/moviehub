class MoviesController < ApplicationController
  before_action :authenticate_user!, except: [ :index, :show ]
  before_action :set_movie, only: [ :show, :edit, :update, :destroy ]
  before_action :authorize_movie!, only: [ :edit, :update, :destroy ]

  include Pagy::Backend

  def index
    # Filmes ordenados do mais novo para o mais antigo e apenas 6 por página
    @movies = Movie.recent.paginate(page: params[:page], per_page: 6)
  end

  def show
    # Já está sendo feito pelo before_action :set_movie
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
