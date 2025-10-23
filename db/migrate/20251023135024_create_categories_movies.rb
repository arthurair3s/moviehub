class CreateCategoriesMovies < ActiveRecord::Migration[8.0]
  def change
    create_table :categories_movies do |t|
      t.references :movie, null: false, foreign_key: true
      t.references :category, null: false, foreign_key: true

      t.timestamps
    end

    add_index :categories_movies, [ :movie_id, :category_id ], unique: true
  end
end
