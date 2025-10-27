# spec/requests/movies_spec.rb
require "rails_helper"

RSpec.describe "Movies", type: :request do
  let(:locale) { :"pt-BR" }

  let(:user) { User.create!(name: "Arthur", email: "arthur@example.com", password: "123456") }
  let(:other_user) { User.create!(name: "Outro", email: "outro@example.com", password: "123456") }
  let!(:movie) { Movie.create!(title: "Matrix", director: "Wachowski", year: 1999, duration: 120, user: user) }

  # =====================
  # 🔹 Index e Show
  # =====================
  describe "GET /movies" do
    it "retorna 200 para visitantes" do
      get movies_path(locale:)
      expect(response).to have_http_status(:ok)
      expect(response.body).to include("Matrix")
    end

    it "filtra filmes por diretor" do
      get movies_path(locale:, params: { director: "Wachowski" })
      expect(response).to have_http_status(:ok)
      expect(response.body).to include("Matrix")
    end
  end

  describe "GET /movies/:id" do
    it "exibe o filme corretamente" do
      get movie_path(locale:, id: movie.id)
      expect(response).to have_http_status(:ok)
      expect(response.body).to include("Matrix")
    end
  end

  # =====================
  # 🔹 Criação
  # =====================
  describe "POST /movies" do
    let(:valid_params) do
      { movie: { title: "Novo Filme", director: "Dir", year: 2020, duration: 100 } }
    end

    it "redireciona para login se não estiver autenticado" do
      post movies_path(locale:), params: valid_params
      expect(response).to redirect_to(new_user_session_path)
    end

    it "cria um novo filme autenticado" do
      sign_in user
      expect {
        post movies_path(locale:), params: valid_params
      }.to change(Movie, :count).by(1)

      expect(response).to redirect_to(movie_path(locale:, id: Movie.last.id))
      follow_redirect!
      expect(response.body).to include("Filme cadastrado com sucesso!")
    end

    it "retorna erro 422 se os dados forem inválidos" do
      sign_in user
      post movies_path(locale:), params: { movie: { title: "" } }
      expect(response).to have_http_status(:unprocessable_entity)
    end
  end

  # =====================
  # 🔹 Edição e atualização
  # =====================
  describe "GET /movies/:id/edit" do
    it "bloqueia usuários não autenticados" do
      get edit_movie_path(locale:, id: movie.id)
      expect(response).to redirect_to(new_user_session_path)
    end

    it "permite acesso ao dono do filme" do
      sign_in user
      get edit_movie_path(locale:, id: movie.id)
      expect(response).to have_http_status(:ok)
    end

    it "redireciona se outro usuário tentar editar o filme" do
      sign_in other_user
      get edit_movie_path(locale:, id: movie.id)
      expect(response).to redirect_to(movies_path(locale:))
      follow_redirect!
      expect(response.body).to include("Você não tem permissão para realizar essa ação")
    end
  end

  describe "PATCH /movies/:id" do
    it "atualiza o filme se for o dono" do
      sign_in user
      patch movie_path(locale:, id: movie.id), params: { movie: { title: "Atualizado" } }
      expect(response).to redirect_to(movie_path(locale:, id: movie.id))
      expect(movie.reload.title).to eq("Atualizado")
    end

    it "bloqueia atualização por outro usuário" do
      sign_in other_user
      patch movie_path(locale:, id: movie.id), params: { movie: { title: "Hackeado" } }
      expect(response).to redirect_to(movies_path(locale:))
      expect(movie.reload.title).not_to eq("Hackeado")
    end

    it "retorna erro 422 com dados inválidos" do
      sign_in user
      patch movie_path(locale:, id: movie.id), params: { movie: { title: "" } }
      expect(response).to have_http_status(:unprocessable_entity)
    end
  end

  # =====================
  # 🔹 Exclusão
  # =====================
  describe "DELETE /movies/:id" do
    it "bloqueia se não estiver autenticado" do
      delete movie_path(locale:, id: movie.id)
      expect(response).to redirect_to(new_user_session_path)
    end

    it "permite exclusão pelo dono" do
      sign_in user
      expect {
        delete movie_path(locale:, id: movie.id)
      }.to change(Movie, :count).by(-1)
      expect(response).to redirect_to(movies_path(locale:))
    end

    it "bloqueia exclusão de outro usuário" do
      sign_in other_user
      delete movie_path(locale:, id: movie.id)
      expect(response).to redirect_to(movies_path(locale:))
      expect(Movie.exists?(movie.id)).to be true
    end
  end

  # =====================
  # 🔹 fetch_from_ai (IA)
  # =====================
  describe "POST /movies/fetch_from_ai" do
    before { sign_in user }

    it "retorna sucesso com dados válidos da IA" do
      allow_any_instance_of(Ai::InfoFetcherService)
        .to receive(:call)
        .and_return({ success: true, data: { title: "Inception", year: 2010 } })

      post fetch_from_ai_movies_path(locale:), params: { title: "Inception" }
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)["title"]).to eq("Inception")
    end

    it "retorna aviso quando IA responde com warning" do
      allow_any_instance_of(Ai::InfoFetcherService)
        .to receive(:call)
        .and_return({ warning: true, message: "Partial info" })

      post fetch_from_ai_movies_path(locale:), params: { title: "Incomplete" }
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)["warning"]).to be true
    end

    it "retorna erro 400 quando IA falha" do
      allow_any_instance_of(Ai::InfoFetcherService)
        .to receive(:call)
        .and_return({ success: false, error: "API error" })

      post fetch_from_ai_movies_path(locale:), params: { title: "Error" }
      expect(response).to have_http_status(:bad_request)
      expect(JSON.parse(response.body)["error"]).to eq("API error")
    end
  end
end
