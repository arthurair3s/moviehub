# db/migrate/20251024030432_remove_active_storage_tables.rb

class RemoveActiveStorageTables < ActiveRecord::Migration[8.0]
  def change
    # 1. Remover a tabela que depende das outras (variant_records)
    drop_table :active_storage_variant_records

    # 2. Remover a tabela de anexos (attachments, que depende de blobs)
    drop_table :active_storage_attachments

    # 3. Remover a tabela principal de dados (blobs)
    drop_table :active_storage_blobs
  end
end
