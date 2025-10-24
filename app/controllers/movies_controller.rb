class MoviesController < ApplicationController
  require "openai"

  before_action :authenticate_user!, except: [ :index, :show ]
  before_action :set_movie, only: [ :show, :edit, :update, :destroy ]
  before_action :authorize_movie!, only: [ :edit, :update, :destroy ]

  # -------------------------
  # LISTAGEM E FILTROS
  # -------------------------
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

  # -------------------------
  # CRUD PADRÃO
  # -------------------------
  def show; end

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

  def edit; end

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

  # -------------------------
  # INTEGRAÇÃO COM IA
  # -------------------------
  def fetch_from_ai
    Rails.logger.info "Usando API key: #{ENV["OPENAI_API_KEY"][0..6]}..."

    title = params[:title]

    if title.blank?
      return render json: { error: "O título não pode estar vazio." }, status: :bad_request
    end

    begin
      client = OpenAI::Client.new(
        access_token: ENV["OPENAI_API_KEY"]
        # organization_id: ENV["OPENAI_ORG_ID"],
        # project_id: ENV["OPENAI_PROJECT_ID"]
      )

      prompt = <<~PROMPT
        Gere as informações de um filme chamado "#{title}".
        Retorne os dados **no formato JSON** com os seguintes campos:
        {
          "sinopse": "descrição breve em português",
          "ano": 2020,
          "duracao": 120,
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
      movie_data = JSON.parse(raw_text) rescue nil

      if movie_data.nil?
        raise "A resposta da IA não pôde ser interpretada como JSON."
      end

      render json: movie_data, status: :ok
    rescue => e
      Rails.logger.error("Erro na integração com IA: #{e.message}")
      render json: { error: "Erro ao buscar informações via IA: #{e.message}" },
            status: :internal_server_error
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
    unless @movie.user == current_user
      redirect_to movies_path, alert: "Você não tem permissão para isso."
    end
  end
end
