class ApplicationController < ActionController::Base
  before_action :set_locale

  private

  # Define o idioma ativo da aplicação
  def set_locale
    I18n.locale = params[:locale] || I18n.default_locale
  end

  # Extrai o locale na ordem de prioridade: params, session, header, default
  def extract_locale
    locale_from_params || locale_from_session || locale_from_header
  end

  # Verifica o parâmetro :locale da URL
  def locale_from_params
    locale = params[:locale]
    I18n.available_locales.map(&:to_s).include?(locale) ? locale : nil
  end

  # Verifica o locale na sessão
  def locale_from_session
    session[:locale]
  end

  # Extrai idioma do cabeçalho do navegador
  def locale_from_header
    request.env["HTTP_ACCEPT_LANGUAGE"]
      &.scan(/[a-zA-Z-]+/)
      &.map { |l| l.downcase.tr("_", "-") }
      &.find { |l| I18n.available_locales.map(&:to_s).include?(l) }
  end

  # Salva o locale na sessão quando mudar
  def switch_locale
    if params[:locale] && I18n.available_locales.map(&:to_s).include?(params[:locale])
      session[:locale] = params[:locale]
    end
  end

  # Garante que o parâmetro de locale seja mantido em todos os links e redirecionamentos
  def default_url_options
    { locale: I18n.locale }
  end
end
