# Configuração do ambiente de testes — usado exclusivamente para rodar a suíte de testes.
Rails.application.configure do
  config.enable_reloading = false
  config.eager_load = ENV["CI"].present?

  config.public_file_server.headers = { "cache-control" => "public, max-age=3600" }

  config.consider_all_requests_local = true
  config.cache_store = :null_store

  config.action_dispatch.show_exceptions = :rescuable
  config.action_controller.allow_forgery_protection = false

  config.active_storage.service = :test

  # E-mails são acumulados em memória e não enviados de fato
  config.action_mailer.delivery_method = :test
  config.action_mailer.default_url_options = { host: "example.com" }

  config.active_support.deprecation = :stderr

  # Gera erro se um before_action fizer referência a uma ação inexistente
  config.action_controller.raise_on_missing_callback_actions = true
end
