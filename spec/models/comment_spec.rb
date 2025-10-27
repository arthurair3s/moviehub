# spec/models/comment_spec.rb
require "rails_helper"

RSpec.describe Comment, type: :model do
  before { I18n.locale = :en }

  # =====================
  # 🔹 Validações
  # =====================
  it "é inválido sem conteúdo" do
    comment = Comment.new(content: nil, movie: Movie.new)
    expect(comment).not_to be_valid
    expect(comment.errors[:content]).to include("can't be blank")
  end

  it "é inválido com conteúdo muito longo" do
    comment = Comment.new(content: "a" * 1200, movie: Movie.new)
    expect(comment).not_to be_valid
  end

  it "exige nome anônimo quando user é nulo" do
    comment = Comment.new(content: "Comentário", anonymous_name: nil, movie: Movie.new)
    expect(comment).not_to be_valid
    expect(comment.errors[:anonymous_name]).to include("can't be blank")
  end

  it "permite nome anônimo vazio se houver usuário" do
    user = User.new(name: "Arthur", email: "arthur@example.com", password: "123456")
    comment = Comment.new(content: "Comentário", anonymous_name: nil, movie: Movie.new, user: user)
    expect(comment).to be_valid
  end

  it "é inválido se o nome anônimo exceder 50 caracteres" do
    comment = Comment.new(
      content: "Comentário",
      anonymous_name: "a" * 60,
      movie: Movie.new
    )
    expect(comment).not_to be_valid
  end

  # =====================
  # 🔹 Associações
  # =====================
  it "pertence a um filme" do
    assoc = described_class.reflect_on_association(:movie)
    expect(assoc.macro).to eq(:belongs_to)
  end

  it "pertence opcionalmente a um usuário" do
    assoc = described_class.reflect_on_association(:user)
    expect(assoc.macro).to eq(:belongs_to)
    expect(assoc.options[:optional]).to eq(true)
  end

  # =====================
  # 🔹 Escopos
  # =====================
  describe ".recent" do
    before { I18n.locale = :en }

    it "ordena os comentários do mais recente para o mais antigo" do
      movie = Movie.create!(title: "Filme", director: "Dir", year: 2020, duration: 100, user: User.create!(name: "User", email: "u@u.com", password: "123456"))
      older = Comment.create!(content: "Antigo", movie: movie, anonymous_name: "Anon")
      newer = Comment.create!(content: "Novo", movie: movie, anonymous_name: "Anon")
      expect(Comment.recent.first).to eq(newer)
    end
  end

  # =====================
  # 🔹 Métodos de instância
  # =====================
  describe "#author_name" do
    before { I18n.locale = :en }

    it "retorna o nome do usuário se houver" do
      user = User.create!(name: "Arthur", email: "arthur@example.com", password: "123456")
      movie = Movie.create!(title: "Filme", director: "Dir", year: 2020, duration: 120, user: user)
      comment = Comment.new(content: "Comentário", movie: movie, user: user)
      expect(comment.author_name).to eq("Arthur")
    end

    it "retorna o nome anônimo se não houver usuário" do
      movie = Movie.create!(title: "Filme", director: "Dir", year: 2020, duration: 120, user: User.create!(name: "U", email: "u@u.com", password: "123456"))
      comment = Comment.new(content: "Comentário", movie: movie, anonymous_name: "Visitante")
      expect(comment.author_name).to eq("Visitante")
    end

    it "retorna 'Anônimo' se não houver usuário nem nome anônimo" do
      movie = Movie.create!(title: "Filme", director: "Dir", year: 2020, duration: 120, user: User.create!(name: "U", email: "u2@u.com", password: "123456"))
      comment = Comment.new(content: "Comentário", movie: movie)
      expect(comment.author_name).to eq("Anônimo")
    end
  end

  describe "#anonymous?" do
    before { I18n.locale = :en }

    it "retorna true quando não há usuário" do
      comment = Comment.new(user: nil)
      expect(comment.anonymous?).to be true
    end

    it "retorna false quando há usuário associado" do
      user = User.new(name: "Arthur", email: "arthur@example.com", password: "123456")
      comment = Comment.new(user: user)
      expect(comment.anonymous?).to be false
    end
  end
end
