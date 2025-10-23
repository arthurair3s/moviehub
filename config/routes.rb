Rails.application.routes.draw do
  # Rotas de saúde
  get "up" => "rails/health#show", as: :rails_health_check

  # Página inicial do sistema (catálogo de filmes)
  root "movies#index"

  # Autenticação (gerenciada pelo Devise)
  devise_for :users, controllers: {
    registrations: "users/registrations"
  }

  # Rota customizada para edição de perfil
  get "profile", to: "users#edit", as: "edit_profile"
  patch "profile", to: "users#update"
  put "profile", to: "users#update"

  # Rotas de Filmes e Comentários (Aninhadas)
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
