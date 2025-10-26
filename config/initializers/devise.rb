Devise.setup do |config|
  # Remetente padrão para e-mails do Devise (usa variável de ambiente se disponível)
  config.mailer_sender =   "MovieHub Suporte <no-reply@moviehub.com>"

  require "devise/orm/active_record"

  config.case_insensitive_keys = [ :email ]
  config.strip_whitespace_keys = [ :email ]
  config.skip_session_storage = [ :http_auth ]

  config.stretches = Rails.env.test? ? 1 : 12
  config.reconfirmable = true
  config.expire_all_remember_me_on_sign_out = true
  config.password_length = 6..128
  config.email_regexp = /\A[^@\s]+@[^@\s]+\z/
  config.reset_password_within = 6.hours

  # Define os status padrão usados nos redirecionamentos e respostas de erro
  config.responder.error_status = :unprocessable_entity
  config.responder.redirect_status = :see_other
end
