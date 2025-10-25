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

    # Filmes e Comentários
    resources :movies do
      collection do
        post :fetch_from_ai
      end

      resources :comments, only: [ :create, :destroy ]
    end

    if Rails.env.production?
      get "/admin/fix_duplicates", to: "admin#fix_duplicates"
    end
  end
end
