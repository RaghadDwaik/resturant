ENV["RAILS_ENV"] ||= "test"
require_relative "../config/environment"
require "rails/test_help"
require "capybara/rails"
require "capybara/minitest"


# Webdrivers configuration
Webdrivers.install_dir = ENV.fetch('WEBDRIVERS_DIR', File.expand_path('~/.webdrivers'))
Webdrivers::Chromedriver.update
Webdrivers::Chromedriver.required_version = '135.0.7049.114'

class ActiveSupport::TestCase
  parallelize(workers: :number_of_processors)
end