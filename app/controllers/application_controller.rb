class ApplicationController < ActionController::Base
  include Pundit::Authorization if defined?(Pundit)
  include Pagy::Backend

  before_action :configure_permitted_parameters, if: :devise_controller?

  protected

  def configure_permitted_parameters
    # Para sign_up
    devise_parameter_sanitizer.permit(:sign_up, keys: [ :name ])
    # Para update do account (editar perfil)
    devise_parameter_sanitizer.permit(:account_update, keys: [ :name ])
  end
end
