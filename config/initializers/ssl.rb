if Rails.env.production?
  Rails.application.config.ssl_options = { hsts: { subdomains: true } }
end
