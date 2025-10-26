source "https://rubygems.org"

ruby "3.4.7"

# Core Rails
gem "rails", "~> 8.0.3"
gem "pg", "~> 1.1"
gem "puma", ">= 5.0"
gem "sprockets-rails"

# Front-end
gem "importmap-rails"
gem "stimulus-rails"
gem "turbo-rails"
gem "tailwindcss-rails"

# Autenticação e Autorização
gem "devise"
gem "pundit"

# Uploads e imagens
gem "image_processing", "~> 1.2"
gem "aws-sdk-s3", require: false   # 👈 necessário pro Active Storage + S3

# Internacionalização
gem "rails-i18n"

# Utilidades de desenvolvimento
gem "dotenv-rails", groups: %i[development test]
gem "web-console"
gem "letter_opener"
gem "letter_opener_web"
gem "factory_bot_rails"
gem "faker"
gem "rubocop-rails-omakase"
gem "brakeman"

# Testes
gem "rspec-rails"

# Paginação
gem "pagy"
gem "will_paginate", "~> 4.0"

# Outras libs úteis
gem "ruby-openai", "~> 7.0"
gem "mailgun-ruby", "~> 1.2"

# Compatibilidade de timezone (necessário no Windows)
gem "tzinfo-data", platforms: %i[mingw mswin x64_mingw jruby]

gem "bootsnap", require: false

gem "fiddle"

group :development do
  gem "web-console"
end
