class UsersController < ApplicationController
  before_action :authenticate_user!

  def edit
    @user = current_user
  end

  def update
    @user = current_user

    # Se o usuário quer alterar senha
    if params[:user][:password].present? || params[:user][:password_confirmation].present?
      if @user.update_with_password(user_params)
        bypass_sign_in(@user)
        redirect_to edit_profile_path, notice: t("controllers.users.updated_success")
      else
        render :edit, status: :unprocessable_entity
      end
    else
      # Atualiza sem exigir senha (apenas nome, por exemplo)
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
