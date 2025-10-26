source "https://rubygems.org"

ruby "3.4.7"

# -------------------------------
# 🎬 CORE FRAMEWORK
# -------------------------------
gem "rails", "~> 8.0.3"
gem "pg", "~> 1.1"
gem "puma", ">= 5.0"
gem "sprockets-rails"

# -------------------------------
# 💅 FRONT-END
# -------------------------------
gem "importmap-rails"
gem "stimulus-rails"
gem "turbo-rails"
gem "tailwindcss-rails"

# -------------------------------
# 🔐 AUTENTICAÇÃO & AUTORIZAÇÃO
# -------------------------------
gem "devise"
gem "pundit"

# -------------------------------
# 🖼️ UPLOADS E IMAGENS
# -------------------------------
gem "image_processing", "~> 1.2"
gem "aws-sdk-s3", require: false

# -------------------------------
# 🌍 INTERNACIONALIZAÇÃO
# -------------------------------
gem "rails-i18n"

# -------------------------------
# 🧰 UTILIDADES
# -------------------------------
gem "pagy"
gem "will_paginate", "~> 4.0"
gem "ruby-openai", "~> 7.0"
gem "mailgun-ruby", "~> 1.2"
gem "bootsnap", require: false
gem "fiddle"

# -------------------------------
# 🧪 TESTES
# -------------------------------
group :test do
  gem "rspec-rails"
  gem "factory_bot_rails"
  gem "faker"
end

# -------------------------------
# 💻 DESENVOLVIMENTO
# -------------------------------
group :development do
  gem "web-console"
  gem "letter_opener"
  gem "letter_opener_web"
  gem "rubocop-rails-omakase"
  gem "brakeman"
end

# -------------------------------
# 🧪 DESENVOLVIMENTO + TESTE
# -------------------------------
group :development, :test do
  gem "dotenv-rails"
end

# -------------------------------
# 🪟 WINDOWS / COMPATIBILIDADE
# -------------------------------
gem "tzinfo-data", platforms: %i[mingw mswin x64_mingw jruby]
