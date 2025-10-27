# spec/models/movie_spec.rb
require "rails_helper"

RSpec.describe Movie, type: :model do
  before { I18n.locale = :en }

  # =====================
  # 🔹 Validações
  # =====================
  it "é inválido sem título" do
    movie = Movie.new(director: "Diretor", year: 2020, duration: 120, user: User.new)
    expect(movie).not_to be_valid
    expect(movie.errors[:title]).to include("can't be blank")
  end

  it "é inválido sem diretor" do
    movie = Movie.new(title: "Filme", year: 2020, duration: 120, user: User.new)
    expect(movie).not_to be_valid
    expect(movie.errors[:director]).to include("can't be blank")
  end

  it "é inválido sem ano" do
    movie = Movie.new(title: "Filme", director: "Diretor", duration: 120, user: User.new)
    expect(movie).not_to be_valid
    expect(movie.errors[:year]).to include("can't be blank")
  end

  it "é inválido com ano anterior a 1888" do
    movie = Movie.new(title: "Filme", director: "Diretor", year: 1800, duration: 120, user: User.new)
    expect(movie).not_to be_valid
  end

  it "é inválido com duração não numérica" do
    movie = Movie.new(title: "Filme", director: "Diretor", year: 2000, duration: "duas horas", user: User.new)
    expect(movie).not_to be_valid
  end

  it "é inválido com sinopse muito longa" do
    movie = Movie.new(
      title: "Filme",
      director: "Diretor",
      year: 2020,
      duration: 120,
      synopsis: "a" * 2100,
      user: User.new
    )
    expect(movie).not_to be_valid
  end

  # =====================
  # 🔹 Associações
  # =====================
  it "pertence a um usuário" do
    assoc = described_class.reflect_on_association(:user)
    expect(assoc.macro).to eq(:belongs_to)
  end

  it "possui vários comentários" do
    assoc = described_class.reflect_on_association(:comments)
    expect(assoc.macro).to eq(:has_many)
  end

  it "possui várias categorias por meio de categories_movies" do
    assoc = described_class.reflect_on_association(:categories)
    expect(assoc.macro).to eq(:has_many)
    expect(assoc.options[:through]).to eq(:categories_movies)
  end

  it "possui um poster anexado" do
    movie = Movie.new
    expect(movie.respond_to?(:poster)).to be true
  end

  # =====================
  # 🔹 Escopos
  # =====================
  describe ".recent" do
    before { I18n.locale = :en }

    it "ordena os filmes do mais recente para o mais antigo" do
      older = Movie.create!(title: "Antigo", director: "A", year: 2000, duration: 100, user: User.create!(name: "U", email: "a@a.com", password: "123456"))
      newer = Movie.create!(title: "Novo", director: "B", year: 2020, duration: 100, user: older.user)
      expect(Movie.recent.first).to eq(newer)
    end
  end

  describe ".search" do
    before { I18n.locale = :en }

    let!(:user) { User.create!(name: "User", email: "user@example.com", password: "123456") }
    let!(:movie1) { Movie.create!(title: "Matrix", director: "Wachowski", year: 1999, duration: 120, user: user) }
    let!(:movie2) { Movie.create!(title: "Titanic", director: "Cameron", year: 1997, duration: 195, user: user) }

    it "retorna todos se a busca estiver vazia" do
      expect(Movie.search("", "en")).to include(movie1, movie2)
    end

    it "retorna filmes que correspondem ao título" do
      results = Movie.search("Matrix", "en")
      expect(results).to include(movie1)
      expect(results).not_to include(movie2)
    end
  end

  # =====================
  # 🔹 Métodos de tradução
  # =====================
  describe "#store_translation" do
    before { I18n.locale = :en }

    it "armazena corretamente a tradução fornecida" do
      user = User.create!(name: "User", email: "user2@example.com", password: "123456")
      movie = Movie.create!(title: "Filme", director: "Dir", year: 2020, duration: 120, user: user)
      movie.store_translation("en", title_translated: "Movie", synopsis_translated: "Description")

      expect(movie.translations["en"]["title"]).to eq("Movie")
      expect(movie.translations["en"]["synopsis"]).to eq("Description")
    end
  end

  describe "#translated_title e #translated_synopsis" do
    before { I18n.locale = :en }

    it "retorna tradução se existir" do
      movie = Movie.new(
        title: "Título Original",
        synopsis: "Sinopse original",
        translations: { "en" => { "title" => "Translated Title", "synopsis" => "Translated Synopsis" } }
      )
      expect(movie.translated_title(:en)).to eq("Translated Title")
      expect(movie.translated_synopsis(:en)).to eq("Translated Synopsis")
    end

    it "retorna valores originais se não houver tradução" do
      movie = Movie.new(title: "Título Original", synopsis: "Sinopse original")
      expect(movie.translated_title(:en)).to eq("Título Original")
      expect(movie.translated_synopsis(:en)).to eq("Sinopse original")
    end
  end

  # =====================
  # 🔹 Callbacks e jobs
  # =====================
  describe "callback after_create_commit" do
    before { I18n.locale = :en }

    it "enfileira o TranslateMovieJob após criação" do
      user = User.create!(name: "User", email: "user3@example.com", password: "123456")
      expect {
        Movie.create!(title: "Job Test", director: "Dir", year: 2020, duration: 100, user: user)
      }.to have_enqueued_job(TranslateMovieJob)
    end
  end
end
