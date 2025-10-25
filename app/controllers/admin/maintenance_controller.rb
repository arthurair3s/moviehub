module Admin
  class MaintenanceController < ApplicationController
    def sync_categories
      begin
        duplicated_keys = Category.select(:key)
                                  .group(:key)
                                  .having("COUNT(*) > 1")
                                  .pluck(:key)

        if duplicated_keys.empty?
          render plain: "✅ Nenhuma categoria duplicada encontrada."
          return
        end

        total_removed = 0
        duplicated_keys.each do |key|
          duplicates = Category.where(key: key).order(:id)
          to_remove = duplicates.offset(1)
          total_removed += to_remove.count
          to_remove.destroy_all
        end

        render plain: "🧹 Limpeza concluída: #{total_removed} duplicadas removidas."
      rescue => e
        render plain: "❌ Erro ao limpar duplicadas: #{e.message}"
      end
    end
  end
end
