class AddNameToUsers < ActiveRecord::Migration[8.0]
  def change
    # Adiciona a nova coluna 'name'
    add_column :users, :name, :string, limit: 100

    # As linhas abaixo apenas reforçam o que o Devise já tentou fazer
    # na migration inicial, mas é bom para garantir a unicidade no DB
    add_index  :users, :email, unique: true unless index_exists?(:users, :email)
    change_column_null :users, :email, false # Já deve ser NOT NULL
  end
end
