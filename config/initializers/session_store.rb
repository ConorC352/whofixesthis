Rails.application.config.session_store :cookie_store, key: '_whofixesthis_session'

# Note: Rack::Session::Cookie serializer configuration moved in Rails 8
# Session handling is now managed by Rails directly
