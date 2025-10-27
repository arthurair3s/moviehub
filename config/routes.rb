Rails.application.routes.draw do
  scope "(:locale)", locale: /pt-BR|en/ do
    # Verificação de status da aplicação
    get "up" => "rails/health#show", as: :rails_health_check

    # Página inicial (catálogo de filmes)
    root "movies#index"

    # Rotas do Devise (autenticação)
    devise_for :users, controllers: {
      passwords: "passwords"
    }


    # Perfil do usuário (edição e atualização)
    get "profile", to: "users#edit", as: "edit_profile"
    patch "profile", to: "users#update"
    put "profile", to: "users#update"

    # Busca explícita de filmes (usada em filtros e pesquisa)
    get "/movies/search", to: "movies#index"

    # Importação de arquivos CSV de filmes
    resources :import_batches, only: %i[new create show]

    # CRUD de filmes e comentários associados
    resources :movies do
      collection do
        # Endpoint usado pela IA para preencher dados automaticamente
        post :fetch_from_ai
      end

      resources :comments, only: [ :create, :destroy ]
    end

    # Área administrativa (sincronização de categorias)
    namespace :admin do
      get "sync_categories", to: "maintenance#sync_categories"
    end

    # Para testes de envio de email em produção
    if Rails.env.production? || Rails.env.development?
      mount LetterOpenerWeb::Engine, at: "/emails"
    end
  end
end
