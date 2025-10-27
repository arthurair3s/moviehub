class PasswordsController < Devise::PasswordsController
  protected

  # Redireciona após enviar o e-mail de redefinição
  def after_sending_reset_password_instructions_path_for(_resource_name)
    "/emails"
  end
end
