# app/controllers/admin/maintenance_controller.rb
module Admin
  class MaintenanceController < ApplicationController
    before_action :authenticate_user!  # garante que só admin logado acesse
    before_action :ensure_admin        # bloqueia usuários comuns

    def sync_categories
      # Passo 1: identifica chaves duplicadas
      duplicated_keys = Category
        .select(:key)
        .group(:key)
        .having("COUNT(*) > 1")
        .pluck(:key)

      if duplicated_keys.empty?
        render plain: "✅ Nenhuma categoria duplicada encontrada."
        return
      end

      # Passo 2: para cada key duplicada, mantém apenas a primeira e apaga o resto
      total_removed = 0
      duplicated_keys.each do |key|
        duplicates = Category.where(key: key).order(:id)
        duplicates.offset(1).destroy_all
        total_removed += duplicates.count - 1
      end

      # Passo 3: imprime o resultado
      render plain: "🧹 Limpeza concluída: #{total_removed} duplicadas removidas."
    end

    private

    def ensure_admin
      unless current_user&.email&.ends_with?("@seu_dominio.com") || current_user&.admin?
        render plain: "🚫 Acesso negado", status: :forbidden
      end
    end
  end
end
