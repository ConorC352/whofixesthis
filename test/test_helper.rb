ENV["RAILS_ENV"] ||= "test"
require_relative "../config/environment"
require "rails/test_help"

class ActiveSupport::TestCase
  fixtures :all

  def admin_login
    post admin_login_path, params: { password: "admin123" }
  end
end
