Rails.application.routes.draw do
  scope "(:locale)", locale: /pt-BR|en/ do
    # Rotas de saúde
    get "up" => "rails/health#show", as: :rails_health_check

    # Página inicial do sistema (catálogo de filmes)
    root "movies#index"

    # Autenticação (gerenciada pelo Devise)
    devise_for :users

    # Rota customizada para edição de perfil
    get "profile", to: "users#edit", as: "edit_profile"
    patch "profile", to: "users#update"
    put "profile", to: "users#update"

    # ROTA DE BUSCA EXPLÍCITA
    get "/movies/search", to: "movies#index"

    # Rotas de Filmes e Comentários (Aninhadas)
    resources :movies, except: [ :index ] do
      collection do
        post :fetch_from_ai
      end

      resources :comments, only: [ :create, :destroy ]
    end
  end
end
