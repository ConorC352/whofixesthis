require_relative "boot"

require "rails/all"

# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

module Whofixesthis
  class Application < Rails::Application
    # Initialize configuration defaults for originally generated Rails version.
    config.load_defaults 8.0

    config.filter_parameters += [:eircode]

    # Configuration for the application, engines, and railties goes here.
    #
    # These settings can be overridden in specific environments using the files
    # in config/environments, which are auto loaded when Rails starts.

    # Only loads a smaller set of middleware suitable for API only apps.
    # config.api_only = true

    # Configuration for generators
    config.generators do |g|
      g.orm :active_record
      g.test_framework nil
    end
  end
end
