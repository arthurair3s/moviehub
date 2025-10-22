require "rails_helper"

RSpec.describe User, type: :model do
  it "is valid with name, email and password" do
    user = User.new(name: "Arthur", email: "a@example.com", password: "password123")
    expect(user).to be_valid
  end

  it "validates presence of name" do
    user = User.new(email: "a@example.com", password: "password123")
    expect(user).not_to be_valid
    expect(user.errors[:name]).to include("can't be blank")
  end

  it "validates uniqueness of email" do
    create(:user, email: "unique@example.com")
    user = User.new(name: "B", email: "unique@example.com", password: "password123")
    expect(user).not_to be_valid
    expect(user.errors[:email]).to include("has already been taken")
  end
end
