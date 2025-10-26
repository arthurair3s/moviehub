puts "Sincronizando categorias..."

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

ActiveRecord::Base.transaction do
  # Garante que cada categoria seja criada ou atualizada conforme a chave (key)
  categories.each do |cat|
    Category.upsert(
      { key: cat[:key], name: cat[:name], updated_at: Time.current, created_at: Time.current },
      unique_by: :key
    )
  end
end

puts "Categorias sincronizadas com sucesso!"
