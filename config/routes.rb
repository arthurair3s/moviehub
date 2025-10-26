Rails.application.routes.draw do
  scope "(:locale)", locale: /pt-BR|en/ do
    # Rotas de saúde
    get "up" => "rails/health#show", as: :rails_health_check

    # Página inicial (catálogo)
    root "movies#index"

    # Autenticação (Devise)
    devise_for :users

    # Perfil do usuário
    get "profile", to: "users#edit", as: "edit_profile"
    patch "profile", to: "users#update"
    put "profile", to: "users#update"

    # Busca explícita (mantém)
    get "/movies/search", to: "movies#index"

    # Importação de arquivo CSV
    resources :import_batches, only: %i[new create show]

    # Filmes e Comentários
    resources :movies do
      collection do
        post :fetch_from_ai
      end

      resources :comments, only: [ :create, :destroy ]
    end

    namespace :admin do
      get "sync_categories", to: "maintenance#sync_categories"
    end
  end
end
