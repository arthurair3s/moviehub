# spec/models/category_spec.rb
require "rails_helper"

RSpec.describe Category, type: :model do
  before { I18n.locale = :en }

  # =====================
  # 🔹 Validações
  # =====================
  it "é inválido sem nome" do
    category = Category.new(key: "action")
    expect(category).not_to be_valid
    expect(category.errors[:name]).to include("can't be blank")
  end

  it "é inválido sem chave (key)" do
    category = Category.new(name: "Ação")
    expect(category).not_to be_valid
    expect(category.errors[:key]).to include("can't be blank")
  end

  it "é inválido com chave duplicada" do
    Category.create!(name: "Ação", key: "action")
    duplicate = Category.new(name: "Outra", key: "action")
    expect(duplicate).not_to be_valid
    expect(duplicate.errors[:key]).to include("has already been taken")
  end

  # =====================
  # 🔹 Associações
  # =====================
  it "possui vários vínculos com categories_movies" do
    assoc = described_class.reflect_on_association(:categories_movies)
    expect(assoc.macro).to eq(:has_many)
  end

  it "possui várias movies através de categories_movies" do
    assoc = described_class.reflect_on_association(:movies)
    expect(assoc.macro).to eq(:has_many)
    expect(assoc.options[:through]).to eq(:categories_movies)
  end

  # =====================
  # 🔹 Métodos de instância
  # =====================
  describe "#translated_name" do
    before { I18n.locale = :en }

    it "retorna a tradução quando disponível no arquivo I18n" do
      I18n.backend.store_translations(:en, { categories: { action: "Action" } })
      category = Category.new(name: "Ação")
      expect(category.translated_name).to eq("Ação")
    end

    it "retorna o nome original quando não há tradução" do
      category = Category.new(name: "Fantasia")
      expect(category.translated_name).to eq("Fantasia")
    end
  end
end
