require_relative "boot"

require "rails"
require "csv"
# Pick the frameworks you want:
require "active_model/railtie"
require "active_job/railtie"
require "active_record/railtie"
require "active_storage/engine"
require "action_controller/railtie"
require "action_mailer/railtie"
require "action_mailbox/engine"
require "action_text/engine"
require "action_view/railtie"
require "action_cable/engine"
# require "rails/test_unit/railtie"

# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

module Blog
  class Application < Rails::Application
    config.load_defaults 8.0

    # Internacionalização (I18n)
    config.i18n.available_locales = [ :"pt-BR", :en ]
    config.i18n.default_locale = :"pt-BR"
    config.i18n.fallbacks = [ :"pt-BR" ]
    config.i18n.enforce_available_locales = true

    config.after_initialize do
      I18n.locale = :"pt-BR"
    end

    # Autoload e geração
    config.autoload_lib(ignore: %w[assets tasks])
    config.generators.system_tests = nil

    # Active Job — Fila de Processos (Sidekiq / Async)
    #
    # Define qual adaptador de background jobs será usado.
    # - No Render Free: usa "async" (jobs rodam em threads locais)
    # - Em produção (plano Starter ou superior): defina ACTIVE_JOB_ADAPTER=sidekiq
    #
    # Isso permite mudar o adaptador sem alterar o código.

    config.active_job.queue_adapter = ENV.fetch("ACTIVE_JOB_ADAPTER", "async").to_sym

    # Redis — apenas carregado se existir no ambiente

    #
    # Se a variável REDIS_URL estiver definida, o Rails passa a
    # usá-la para conexões do Sidekiq e ActionCable.

    if ENV["REDIS_URL"].present?
      config.action_cable.url = ENV["REDIS_URL"]
      config.cache_store = :redis_cache_store, { url: ENV["REDIS_URL"], namespace: "cache" }
    end
  end
end
