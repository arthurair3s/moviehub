module Admin
  class MaintenanceController < ApplicationController
    def sync_categories
      begin
        total_removed = 0

        # Remove duplicadas por KEY
        duplicated_keys = Category.select(:key).group(:key).having("COUNT(*) > 1").pluck(:key)
        duplicated_keys.each do |key|
          duplicates = Category.where(key: key).order(:id)
          to_remove = duplicates.offset(1)
          total_removed += to_remove.count
          to_remove.destroy_all
        end

        # Remove duplicadas por NAME
        duplicated_names = Category.select(:name).group(:name).having("COUNT(*) > 1").pluck(:name)
        duplicated_names.each do |name|
          duplicates = Category.where(name: name).order(:id)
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
