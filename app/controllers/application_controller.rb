class ApplicationController < ActionController::Base
  before_action :set_locale

  private

  def set_locale
    I18n.locale = params[:locale] || I18n.default_locale
  end

  def extract_locale
    locale_from_params || locale_from_session || locale_from_header
  end

  def locale_from_params
    locale = params[:locale]
    # Garante que o locale informado nos parâmetros exista entre os disponíveis
    I18n.available_locales.map(&:to_s).include?(locale) ? locale : nil
  end

  def locale_from_session
    session[:locale]
  end

  def locale_from_header
    # Interpreta o header HTTP_ACCEPT_LANGUAGE (ex: "pt-BR,en;q=0.9")
    # e retorna o primeiro idioma que o app suporta
    request.env["HTTP_ACCEPT_LANGUAGE"]
      &.scan(/[a-zA-Z-]+/)
      &.map { |l| l.downcase.tr("_", "-") }
      &.find { |l| I18n.available_locales.map(&:to_s).include?(l) }
  end

  def switch_locale
    # Atualiza a sessão apenas se o locale for válido
    if params[:locale] && I18n.available_locales.map(&:to_s).include?(params[:locale])
      session[:locale] = params[:locale]
    end
  end

  def default_url_options
    # Inclui o locale atual na geração automática de URLs (ex: /pt-BR/movies)
    { locale: I18n.locale }
  end
end
