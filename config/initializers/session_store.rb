Rails.application.config.session_store :cookie_store, key: '_whofixesthis_session'

Rack::Session::Cookie.serializer = JSON
