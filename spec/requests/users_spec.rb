# spec/requests/users_spec.rb
require "rails_helper"

require 'rails_helper'

RSpec.describe "Users", type: :request do
  let!(:user) { User.create!(name: "Arthur", email: "arthur@example.com", password: "123456") }

  describe "GET /profile" do
    it "redireciona para login se não estiver autenticado" do
      get edit_profile_path(locale: :"pt-BR")
      expect(response).to redirect_to(new_user_session_path)
    end

    it "retorna 200 se o usuário estiver autenticado" do
      sign_in user
      get edit_profile_path(locale: :"pt-BR")
      expect(response).to have_http_status(:ok)
    end
  end

  describe "PATCH /profile" do
    before { sign_in user }

    it "atualiza com sucesso e redireciona" do
      patch profile_path(locale: :"pt-BR"), params: { user: { name: "Novo Nome" } }

      expect(response).to have_http_status(:found)
      follow_redirect!
      expect(response).to have_http_status(:ok)
      expect(flash[:notice]).to eq(I18n.t("users.update.updated_success"))
      expect(response.body).to match(/Perfil atualizado com sucesso!/)
    end

    it "atualiza a senha se a senha atual for correta" do
      patch profile_path(locale: :"pt-BR"), params: {
        user: {
          current_password: "123456",
          password: "novasenha",
          password_confirmation: "novasenha"
        }
      }

      expect(response).to have_http_status(:found)
      follow_redirect!
      expect(response).to have_http_status(:ok)
      expect(flash[:notice]).to eq(I18n.t("users.update.updated_success"))
      expect(response.body).to match(/Perfil atualizado com sucesso!/)
    end
  end
end
