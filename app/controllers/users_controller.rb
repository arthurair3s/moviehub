class UsersController < ApplicationController
  before_action :authenticate_user!

  def edit
    @user = current_user
  end

  def update
    @user = current_user

    # Quando há tentativa de alterar a senha, exige verificação de senha atual
    if params[:user][:password].present? || params[:user][:password_confirmation].present?
      if @user.update_with_password(user_params)
        # Garante que o usuário continue logado após atualizar a senha
        bypass_sign_in(@user)
        redirect_to edit_profile_path, notice: t("controllers.users.updated_success")
      else
        render :edit, status: :unprocessable_entity
      end
    else
      # Atualiza dados comuns, sem exigir senha
      if @user.update(user_params.except(:email, :current_password, :password, :password_confirmation))
        redirect_to edit_profile_path, notice: t("controllers.users.updated_success")
      else
        render :edit, status: :unprocessable_entity
      end
    end
  end

  private

  def user_params
    params.require(:user).permit(:name, :email, :password, :password_confirmation, :current_password)
  end
end
