class CreateImportBatches < ActiveRecord::Migration[8.0]
  def change
    create_table :import_batches do |t|
      t.references :user, null: false, foreign_key: true
      t.integer :status, default: 0, null: false
      t.boolean :enrich_with_ai, default: false, null: false
      t.jsonb :results, default: {}
      t.timestamps
    end
  end
end
