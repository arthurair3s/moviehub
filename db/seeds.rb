# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# === CATEGORIAS PADRÃO ===
# Criadas automaticamente em todos os ambientes.
# São idempotentes — se já existirem, não serão duplicadas.

puts "🌱 Populando categorias..."

categories = [
  { key: "action", name: "Ação" },
  { key: "animation", name: "Animação" },
  { key: "adventure", name: "Aventura" },
  { key: "comedy", name: "Comédia" },
  { key: "romantic_comedy", name: "Comédia Romântica" },
  { key: "documentary", name: "Documentário" },
  { key: "drama", name: "Drama" },
  { key: "espionage", name: "Espionagem" },
  { key: "western", name: "Faroeste" },
  { key: "sci_fi", name: "Ficção Científica" },
  { key: "fantasy", name: "Fantasia" },
  { key: "war", name: "Guerra" },
  { key: "musical", name: "Musical" },
  { key: "crime", name: "Policial" },
  { key: "romance", name: "Romance" },
  { key: "horror", name: "Terror" },
  { key: "thriller", name: "Suspense" },
  { key: "mystery", name: "Mistério" }
]

categories.each do |cat|
  category = Category.find_or_initialize_by(key: cat[:key])
  category.update!(name: cat[:name])
end

puts "✅ Categorias criadas/atualizadas com sucesso!"
