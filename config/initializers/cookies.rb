# frozen_string_literal: true

class ApplicationController
  protected

  def skip_session_save?
    false
  end
end

Rack::Session::Cookie.serializer = JSON
