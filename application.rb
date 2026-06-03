require_relative "boot"

require "rails/all"

Bundler.require(*Rails.groups)

module LabEquipmentApi
  class Application < Rails::Application
    config.load_defaults 7.1

    # API-only mode
    config.api_only = true

    # SQLite3 is configured to use the local database file
    config.active_record.sqlite3_production_warning = false
  end
end
