require 'mailgun-ruby'

MailgunClient = Mailgun::Client.new(ENV['MAILGUN_API_KEY'])
