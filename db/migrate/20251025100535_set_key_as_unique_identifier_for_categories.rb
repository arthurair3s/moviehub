class SetKeyAsUniqueIdentifierForCategories < ActiveRecord::Migration[8.0]
  def change
    if index_exists?(:categories, :name, unique: true)
      remove_index :categories, :name
    end

    unless index_exists?(:categories, :name)
      add_index :categories, :name
    end

    unless index_exists?(:categories, :key, unique: true)
      add_index :categories, :key, unique: true
    end
  end
end
