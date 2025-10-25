class ApplicationController < ActionController::Base
  before_action :set_locale

  private

  # Define o idioma ativo da aplicação
  def set_locale
    I18n.locale = extract_locale_from_params ||
                  extract_locale_from_header ||
                  I18n.default_locale
  end

  # Verifica o parâmetro :locale da URL
  def extract_locale_from_params
    locale = params[:locale]
    I18n.available_locales.map(&:to_s).include?(locale) ? locale : nil
  end

  # Extrai idioma do cabeçalho do navegador (ex: "pt-BR", "en-US")
  def extract_locale_from_header
    request.env["HTTP_ACCEPT_LANGUAGE"]
      &.scan(/[a-zA-Z-]+/)
      &.map { |l| l.downcase.tr("_", "-") }
      &.find { |l| I18n.available_locales.map(&:to_s).include?(l) }
  end

  # Garante que o parâmetro de locale seja mantido em todos os links e redirecionamentos
  def default_url_options
    { locale: I18n.locale == I18n.default_locale ? nil : I18n.locale }
  end
end
