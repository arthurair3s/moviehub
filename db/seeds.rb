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

categories = [
  "Ação",
  "Animação",
  "Aventura",
  "Comédia",
  "Comédia Romântica",
  "Documentário",
  "Drama",
  "Espionagem",
  "Faroeste",
  "Ficção Científica",
  "Fantasia",
  "Guerra",
  "Musical",
  "Policial",
  "Romance",
  "Terror",
  "Suspense",
  "Mistério",
  "Filmes Históricos",
  "Cinema de Catástrofe",
  "Comédia Dramática",
  "Filmes Épicos",
  "Erótico",
  "Dança"
]

# Em ambiente de desenvolvimento, opcionalmente limpar as categorias antigas
if Rails.env.development?
  puts "🧹 Limpando categorias existentes (ambiente: development)..."
  Category.destroy_all
end

# Criar ou atualizar categorias
categories.each do |name|
  Category.find_or_create_by!(name: name)
end

puts "✅ Categorias padrão criadas/atualizadas com sucesso!"
puts "→ Total de categorias no banco: #{Category.count}"
puts "→ Categorias: #{Category.order(:name).pluck(:name).join(', ')}"
