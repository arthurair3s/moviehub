require "rails_helper"

RSpec.describe User, type: :model do
  before { I18n.locale = :en }

  # =====================
  # 🔹 Validações básicas
  # =====================
  it "é inválido sem nome" do
    user = User.new(email: "teste@example.com", password: "123456")
    expect(user).not_to be_valid
    expect(user.errors[:name]).to include("can't be blank")
  end

  it "é inválido sem e-mail" do
    user = User.new(name: "Arthur", password: "123456")
    expect(user).not_to be_valid
    expect(user.errors[:email]).to include("can't be blank")
  end

  it "é inválido com e-mail duplicado" do
    User.create!(name: "Usuário 1", email: "teste@example.com", password: "123456")
    user2 = User.new(name: "Usuário 2", email: "teste@example.com", password: "abcdef")
    expect(user2).not_to be_valid
    expect(user2.errors[:email]).to include("is already taken")
  end

  it "é inválido se a senha e confirmação não coincidem" do
    user = User.new(
      name: "Arthur",
      email: "teste2@example.com",
      password: "123456",
      password_confirmation: "654321"
    )
    expect(user).not_to be_valid
  end

  # =====================
  # 🔹 Associações
  # =====================
  it "possui relação has_many com movies" do
    assoc = described_class.reflect_on_association(:movies)
    expect(assoc.macro).to eq(:has_many)
  end

  it "possui relação has_many com comments" do
    assoc = described_class.reflect_on_association(:comments)
    expect(assoc.macro).to eq(:has_many)
  end

  it "possui relação has_many com import_batches" do
    assoc = described_class.reflect_on_association(:import_batches)
    expect(assoc.macro).to eq(:has_many)
  end

  # =====================
  # 🔹 Métodos de instância
  # =====================
  describe "#display_name" do
    it "retorna o nome se estiver presente" do
      user = User.new(name: "Arthur", email: "arthur@example.com")
      expect(user.display_name).to eq("Arthur")
    end

    it "retorna a parte inicial do e-mail se o nome for vazio" do
      user = User.new(name: nil, email: "semnome@example.com")
      expect(user.display_name).to eq("semnome")
    end
  end

  describe "#update_with_password" do
    it "atualiza dados sem exigir senha quando senha não está sendo alterada" do
      user = User.create!(name: "Arthur", email: "arthur@example.com", password: "123456")
      result = user.update_with_password(name: "Novo Nome", email: "arthur@example.com")
      expect(result).to be true
      expect(user.reload.name).to eq("Novo Nome")
    end

    it "não atualiza quando a senha atual é incorreta" do
      user = User.create!(name: "Arthur", email: "arthur@example.com", password: "123456")
      result = user.update_with_password(
        current_password: "errada",
        password: "nova123",
        password_confirmation: "nova123"
      )
      expect(result).to be false
      expect(user.errors[:current_password]).not_to be_empty
    end

    it "atualiza quando a senha atual é correta" do
      user = User.create!(name: "Arthur", email: "arthur@example.com", password: "123456")
      result = user.update_with_password(
        current_password: "123456",
        password: "nova123",
        password_confirmation: "nova123"
      )
      expect(result).to be true
      expect(user.reload.valid_password?("nova123")).to be true
    end
  end
end
