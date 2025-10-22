class AddAnonymousNameToComments < ActiveRecord::Migration[8.0]
  def change
    add_column :comments, :anonymous_name, :string
  end
end
