source "https://rubygems.org"

ruby "3.4.7" # ou a versão que você estiver usando

# --- Núcleo Rails ---
gem "rails", "~> 8.0.3"
gem "pg", "~> 1.1"                 # Banco PostgreSQL
gem "puma", ">= 5.0"               # Servidor web

gem "rails-i18n"

# Carrega variáveis do arquivo .env automaticamente
gem "dotenv-rails", groups: [ :development, :test ]

# --- Frontend básico integrado ao Rails (necessário para views com Turbo) ---
gem "importmap-rails"              # Gerencia JS sem Node
gem "turbo-rails"                  # Atualizações dinâmicas
gem "stimulus-rails"               # JS leve para interatividade

gem "tailwindcss-rails"

# --- Autenticação e Autorização ---
gem "devise"                       # Login, registro, recuperação de senha
gem "pundit"                       # Controle de permissões (quem pode editar o quê)

# --- Paginação e utilidades ---
gem "pagy"                        # Paginação leve e moderna
gem "will_paginate", "~> 4.0"

# --- Uploads (opcional, para poster de filmes) ---
gem "image_processing", "~> 1.2"   # Requerido se for usar ActiveStorage

gem "ruby-openai", "~> 7.0"

# --- Testes e qualidade ---
group :development, :test do
  gem "rspec-rails"                # Framework de testes
  gem "factory_bot_rails"          # Factories para testes
  gem "faker"                      # Geração de dados falsos para seeds e testes
  gem "brakeman", require: false   # Segurança estática
  gem "rubocop-rails-omakase", require: false # Estilo de código padrão Rails

  gem "letter_opener"
  gem "letter_opener_web"
end

# --- Desenvolvimento ---
group :development do
  gem "web-console"                # Console interativo no browser
  gem "letter_opener"
end

gem "sprockets-rails"

# --- Deploy (Render ou outro serviço cloud) ---
gem "bootsnap", require: false     # Melhora inicialização
gem "tzinfo-data", platforms: %i[ windows jruby ]

gem "mailgun-ruby", "~> 1.2"
