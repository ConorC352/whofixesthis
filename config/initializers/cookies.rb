# frozen_string_literal: true

class ApplicationController
  protected

  def skip_session_save?
    false
  end
end

# Note: Rack::Session::Cookie serializer configuration moved to config/application.rb in Rails 8
# Session configuration is now handled by Rails directly
