# db/migrate/XXXXXXXXXXXXXX_make_user_id_optional_in_comments.rb
class MakeUserIdOptionalInComments < ActiveRecord::Migration[7.0]
  def change
    # Remove a restrição NOT NULL da coluna user_id
    change_column_null :comments, :user_id, true
  end
end
