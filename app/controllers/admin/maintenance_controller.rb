module Admin
  class MaintenanceController < ApplicationController
    before_action :authenticate_user!
    before_action :authorize_admin!

    def sync_categories
      # Remove duplicadas (caso existam)
      duplicates = Category.group(:key).having("COUNT(*) > 1").pluck(:key)
      duplicates.each do |dup_key|
        Category.where(key: dup_key).offset(1).destroy_all
      end

      # Sincroniza/atualiza categorias (versão atômica)
      categories = [
        { key: "action", name: "Ação" },
        { key: "animation", name: "Animação" },
        { key: "adventure", name: "Aventura" },
        { key: "comedy", name: "Comédia" },
        { key: "romantic_comedy", name: "Comédia Romântica" },
        { key: "documentary", name: "Documentário" },
        { key: "drama", name: "Drama" },
        { key: "espionage", name: "Espionagem" },
        { key: "western", name: "Faroeste" },
        { key: "sci_fi", name: "Ficção Científica" },
        { key: "fantasy", name: "Fantasia" },
        { key: "war", name: "Guerra" },
        { key: "musical", name: "Musical" },
        { key: "crime", name: "Policial" },
        { key: "romance", name: "Romance" },
        { key: "horror", name: "Terror" },
        { key: "thriller", name: "Suspense" },
        { key: "mystery", name: "Mistério" }
      ]

      ActiveRecord::Base.transaction do
        categories.each do |cat|
          Category.upsert(
            { key: cat[:key], name: cat[:name], updated_at: Time.current, created_at: Time.current },
            unique_by: :key
          )
        end
      end

      redirect_to root_path, notice: "✅ Categorias sincronizadas com sucesso!"
    rescue => e
      redirect_to root_path, alert: "❌ Erro ao sincronizar categorias: #{e.message}"
    end

    private

    def authorize_admin!
      unless current_user&.email&.ends_with?("arthuraires0@gmail.com")
        redirect_to root_path, alert: "Acesso não autorizado."
      end
    end
  end
end
