Rails.application.routes.draw do
  # Rotas de saúde
  get "up" => "rails/health#show", as: :rails_health_check

  # 1. Página inicial do sistema (O catálogo de filmes)
  root "movies#index"

  # REMOVA ou COMENTE esta linha:
  get "/movies", to: redirect("/")

  # 2. Autenticação (gerenciada pelo Devise)
  devise_for :users, controllers: {
    registrations: "users/registrations"
  }

  # Rota customizada para edição de perfil
  get "profile", to: "users#edit", as: "edit_profile"
  patch "profile", to: "users#update"
  put "profile", to: "users#update"

  # 3. Rotas de Filmes e Comentários (Aninhadas)
  resources :movies, except: [ :index ] do
    # Rotas customizadas que agem em toda a coleção (/movies/search)
    collection do
      get :search      # movies#search
    end

    # Rotas customizadas que agem em um membro específico (/movies/:id/fetch_from_ai)
    member do
      post :fetch_from_ai # movies#fetch_from_ai
    end

    # Comentários são aninhados nos filmes (para criar e deletar)
    resources :comments, only: [ :create, :destroy ]
  end
end
