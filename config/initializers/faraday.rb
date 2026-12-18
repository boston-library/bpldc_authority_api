# frozen_string_literal: true

require 'faraday'
require 'faraday/follow_redirects'

Faraday.default_connection = Faraday.new do |conn|
  # Add the redirect middleware to the global default stack
  conn.response :follow_redirects, limit: 3

  # Standard defaults usually included in a Faraday stack
  conn.request :url_encoded
  conn.adapter Faraday.default_adapter
end