# frozen_string_literal: true

module Geomash
  class GeomashController < ApplicationController
    # GET /geomash/tgn/:id
    def tgn
      @geomash_data = Rails.cache.fetch("bpldc:geomash/tgn/#{params[:id]}", skip_nil: true) do
        Geomash::TGN.get_tgn_data(params[:id])
      end
      return_or_not_found
    rescue StandardError => error
      error_response(error, 400)
    end

    # GET /geomash/geonames/:id
    def geonames
      @geomash_data = Rails.cache.fetch("bpldc:geomash/geonames/#{params[:id]}", skip_nil: true) do
        Geomash::Geonames.get_geonames_data(params[:id])
      end

      return_or_not_found
    rescue StandardError => error
      error_response(error, 400)
    end

    # GET /geomash/parse
    def parse
      @geomash_data = Geomash.parse(params[:term], params[:parse_term] == 'true' ? true : false)
      return_or_not_found
    rescue StandardError => error
      error_response(error, 400)
    end

    # GET /geomash/state_town_lookup
    # Only works for MA towns, so we hard-code :state_key param
    def state_town_lookup
      tgn_id = Geomash::TownLookup.state_town_lookup('MA', params[:term])
      @geomash_data = { tgn_id: tgn_id } if tgn_id
      return_or_not_found
    rescue StandardError => error
      error_response(error, 400)
    end

    private

    def return_or_not_found
      if @geomash_data.present?
        render json: @geomash_data
      else
        error_response('no data found', 404)
      end
    end

    def error_response(error, response_code)
      render json: { error: error.to_s }, status: response_code
    end
  end
end
