# frozen_string_literal: true

source 'https://rubygems.org'
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

ruby '3.4.13'
# Bundle edge Rails instead: gem 'rails', github: 'rails/rails'
gem 'rails', '~> 8.1.4'
# Use postgresql as the database for Active Record
gem 'pg', '>= 0.18', '< 2.0'
# Use Puma as the app server
gem 'puma', '~> 8.1.4'
# Build JSON APIs with ease. Read more: https://github.com/rails/jbuilder
# Needed for caching
gem 'connection_pool', '~> 3'
gem 'csv'
gem 'jbuilder', '~> 2.15'
gem 'redis', '>= 5.4.1'

# Reduces boot times through caching; required in config/boot.rb
gem 'bootsnap', '>= 1.1.0', require: false

gem 'geomash', '~> 0.6'

# Use Rack CORS for handling Cross-Origin Resource Sharing (CORS), making cross-origin AJAX possible
gem 'rack-cors', '~> 3.0'

gem 'json', '< 3' # Needs to be like this until the json-ld gem patches compatibility with json > 3
gem 'oj', '~> 3.17'
# Required gems for QA and linked data access
gem 'linkeddata', '~> 3.3'
gem 'qa', '~> 5.17'

gem 'faraday', '~> 2.16'
gem 'faraday-follow_redirects'
gem 'typhoeus', '~> 1.8'

group :development do
  gem 'listen'
  # Use console on exceptions pages [https://github.com/rails/web-console]
  gem 'web-console'
end

group :development, :test do
  gem 'capistrano', '~> 3.19.2', require: false
  gem 'capistrano-rails', '~> 1.7', require: false
  gem 'capistrano-rvm'
  gem 'debug', platforms: %i(mri windows)
  gem 'dotenv-rails', '~> 3.2'
  gem 'factory_bot_rails', '~> 6.5'
  gem 'faker', '~> 3.5'
  gem 'rspec-rails', '~> 8.1'
  gem 'rubocop', '~> 1.93.0', require: false
  gem 'rubocop-factory_bot', '~> 2.28', require: false
  gem 'rubocop-performance', '~> 1.27', require: false
  gem 'rubocop-rails', '~> 2.38', require: false
  gem 'rubocop-rspec', '~> 3.11', require: false
  gem 'rubocop-rspec_rails', '~> 2.33.0', require: false
end

group :test do
  gem 'coveralls_reborn', require: false
  gem 'database_cleaner-active_record', '>= 2.2'
  gem 'rails-controller-testing'
  gem 'shoulda-matchers', '~> 8.0'
  gem 'simplecov', require: false
  gem 'vcr', '~> 6.4'
  gem 'webmock', '~> 4.4'
end

# Windows does not include zoneinfo files, so bundle the tzinfo-data gem
gem 'tzinfo-data', platforms: [:windows, :jruby]
