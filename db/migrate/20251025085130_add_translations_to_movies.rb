class AddTranslationsToMovies < ActiveRecord::Migration[8.0]
  def change
    add_column :movies, :translations, :jsonb
  end
end
