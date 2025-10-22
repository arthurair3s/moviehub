class AddEmailConstraintsToUsers < ActiveRecord::Migration[8.0]
  def change
    # Apenas adicione o índice se ele ainda não existir para evitar erro
    # (Se o seu schema.rb estiver correto, esta linha não será executada)
    unless index_exists?(:users, :email, unique: true)
      add_index :users, :email, unique: true
    end

    # Altera a coluna para garantir NOT NULL, mas sua migration inicial já fez isso
    change_column_null :users, :email, false
  end
end
