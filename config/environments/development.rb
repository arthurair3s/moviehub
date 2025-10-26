require "active_support/core_ext/integer/time"

Rails.application.configure do
  # 🔄 Reload de código e logs mais detalhados (padrão em dev)
  config.enable_reloading = true
  config.eager_load = false
  config.consider_all_requests_local = true
  config.server_timing = true

  # ⚡ Cache local
  if Rails.root.join("tmp/caching-dev.txt").exist?
    config.action_controller.perform_caching = true
    config.action_controller.enable_fragment_cache_logging = true
    config.public_file_server.headers = { "Cache-Control" => "public, max-age=#{2.days.to_i}" }
  else
    config.action_controller.perform_caching = false
  end

  config.cache_store = :memory_store
  config.active_storage.service = :local

  # 💌 Action Mailer (envio de e-mails)
  config.action_mailer.raise_delivery_errors = true
  config.action_mailer.perform_caching = false

  # 🔗 Links gerados nos e-mails (para Devise e outros)
  config.action_mailer.delivery_method = :letter_opener
  config.action_mailer.perform_deliveries = true
  config.action_mailer.default_url_options = { host: "localhost", port: 3000 }


  # 🚀 Método de entrega - SMTP (Mailgun)
  # config.action_mailer.delivery_method = :smtp
  # config.action_mailer.smtp_settings = {
  #  address:              "smtp.mailgun.org",
  #  port:                 587,
  #  domain:               ENV["MAILGUN_DOMAIN"],
  #  user_name:            ENV["MAILGUN_USERNAME"],
  #  password:             ENV["MAILGUN_PASSWORD"],
  #  authentication:       "plain",
  #  enable_starttls_auto: true
  # }

  # 💡 Sugestão opcional: exibir os e-mails no navegador (para debug)
  # gem 'letter_opener' no Gemfile (dentro do grupo development)
  # config.action_mailer.delivery_method = :letter_opener
  # config.action_mailer.perform_deliveries = true

  # 🪶 Outros padrões do Rails
  config.active_support.deprecation = :log
  config.active_record.migration_error = :page_load
  config.active_record.verbose_query_logs = true
  config.active_record.query_log_tags_enabled = true
  config.active_job.verbose_enqueue_logs = true
  config.action_view.annotate_rendered_view_with_filenames = true
  config.action_controller.raise_on_missing_callback_actions = true
end
