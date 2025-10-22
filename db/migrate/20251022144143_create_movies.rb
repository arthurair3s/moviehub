class CreateMovies < ActiveRecord::Migration[8.0]
  def change
    create_table :movies do |t|
      t.string  :title, null: false
      t.text    :synopsis
      t.integer :year, null: false
      t.integer :duration, null: false
      t.string  :director, null: false
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
