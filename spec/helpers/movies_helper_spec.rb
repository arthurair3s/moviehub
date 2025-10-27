require "rails_helper"

RSpec.describe MoviesHelper, type: :helper do
  before { I18n.locale = :en }

  let(:user)  { User.create!(name: "Arthur", email: "arthur@example.com", password: "123456") }
  let(:movie) { Movie.create!(title: "Matrix", director: "Wachowski", year: 1999, duration: 136, user: user) }

  # =====================
  # 🔹 format_duration
  # =====================
  describe "#format_duration" do
    before { I18n.locale = :en }

    it "retorna formato correto com horas e minutos" do
      expect(helper.format_duration(125)).to eq("2h 5min")
    end

    it "retorna apenas minutos quando menor que 60" do
      expect(helper.format_duration(45)).to eq("45min")
    end

    it "retorna apenas horas quando múltiplo de 60" do
      expect(helper.format_duration(120)).to eq("2h")
    end

    it "retorna mensagem padrão quando valor é nulo" do
      expect(helper.format_duration(nil)).to eq("Duração não informada")
    end
  end

  # =====================
  # 🔹 movie_meta_data
  # =====================
  describe "#movie_meta_data" do
    before { I18n.locale = :en }

    it "inclui ano, duração e diretor no HTML" do
      html = helper.movie_meta_data(movie)
      expect(html).to include(movie.year.to_s)
      expect(html).to include(movie.director)
      expect(html).to include(helper.format_duration(movie.duration))
    end
  end

  # =====================
  # 🔹 movie_actions_buttons
  # =====================
  describe "#movie_actions_buttons" do
    before { I18n.locale = :en }

    it "retorna nil se não estiver logado" do
      allow(helper).to receive(:user_signed_in?).and_return(false)
      expect(helper.movie_actions_buttons(movie)).to be_nil
    end

    it "retorna botões se o usuário for o dono" do
      allow(helper).to receive(:user_signed_in?).and_return(true)
      allow(helper).to receive(:current_user).and_return(user)
      html = helper.movie_actions_buttons(movie)
      expect(html).to include("Editar")
      expect(html).to include("Excluir")
    end

    it "não mostra botões se o usuário não for o dono" do
      outro = User.create!(name: "Outro", email: "outro@example.com", password: "123456")
      allow(helper).to receive(:user_signed_in?).and_return(true)
      allow(helper).to receive(:current_user).and_return(outro)
      expect(helper.movie_actions_buttons(movie)).to be_nil
    end
  end

  # =====================
  # 🔹 no_movies_message
  # =====================
  describe "#no_movies_message" do
    before { I18n.locale = :en }

    it "mostra mensagem de incentivo ao login se visitante" do
      allow(helper).to receive(:user_signed_in?).and_return(false)
      html = helper.no_movies_message
      expect(html).to include("Faça login")
      expect(html).to include("Nenhum filme encontrado")
    end

    it "mostra botão para adicionar filme se autenticado" do
      allow(helper).to receive(:user_signed_in?).and_return(true)
      html = helper.no_movies_message
      expect(html).to include("Adicionar Primeiro Filme")
    end
  end
end
