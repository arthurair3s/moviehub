class ApplicationController < ActionController::Base
  before_action :set_locale

  private

  def set_locale
    I18n.locale =
      params[:locale].presence ||
      extract_locale_from_header ||
      I18n.default_locale
  end

  def extract_locale_from_header
    request.env["HTTP_ACCEPT_LANGUAGE"]
      &.scan(/[a-zA-Z-]+/)
      &.map { |l| l.downcase.tr("_", "-") }
      &.find { |l| I18n.available_locales.map(&:to_s).include?(l) }
  end

  def default_url_options
    { locale: I18n.locale == I18n.default_locale ? nil : I18n.locale }
  end
end
