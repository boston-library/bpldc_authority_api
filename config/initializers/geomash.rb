# frozen_string_literal: true

module GeomashConfigPatch
  def config
    @alt_config ||= Rails.application.config_for(:geomash) # use different ivar to prevent issues with gem
  end
end

# Geomash.config[:geonames_username] = ENV.fetch('GEONAMES_USERNAME') { Rails.application.credentials[:geonames_user] }
# Geomash.config[:google_key] = ENV.fetch('GOOGLE_MAPS_API_KEY') { Rails.application.credentials[:google_maps_api_key] }
# # NOTE: Geomash doesn't read ERB in config/geomash.yml, so we make it load it the rails way here
Geomash.singleton_class.prepend(GeomashConfigPatch)