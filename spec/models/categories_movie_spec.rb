require 'rails_helper'

RSpec.describe CategoriesMovie, type: :model do
  let!(:user) { User.create!(name: "User", email: "user@example.com", password: "123456") }
  let!(:movie) { Movie.create!(title: "Matrix", director: "Wachowski", year: 1999, duration: 120, user: user) }
  let!(:category) { Category.create!(name: "Ação", key: "action") }

  it "é válido com movie e category" do
    join = CategoriesMovie.new(movie: movie, category: category)
    expect(join).to be_valid
  end

  it "é inválido sem movie" do
    join = CategoriesMovie.new(movie: nil, category: category)
    expect(join).not_to be_valid
    expect(join.errors[:movie]).to be_present
  end

  it "é inválido sem category" do
    join = CategoriesMovie.new(movie: movie, category: nil)
    expect(join).not_to be_valid
    expect(join.errors[:category]).to be_present
  end

  it "possui as associações belongs_to corretas" do
    expect(described_class.reflect_on_association(:movie).macro).to eq(:belongs_to)
    expect(described_class.reflect_on_association(:category).macro).to eq(:belongs_to)
  end
end
