# Pre-warm the council boundaries GeoJSON cache on boot in production
# so the first user to trigger geolocation does not wait for the ArcGIS call.
Rails.application.config.after_initialize do
  if Rails.env.production?
    Rails.cache.fetch("ireland_council_boundaries_geojson:v2", expires_in: 24.hours) do
      require "open-uri"
      begin
        raw = URI.open(
          StatsController::COUNCIL_GEOJSON_URL,
          open_timeout: 10,
          read_timeout: 20,
          "User-Agent" => "WhoFixesThis/1.0"
        ).read
        boundaries = StatsController.council_boundaries(raw, Council.all.group_by(&:county))
        Rails.logger.info "[warm_cache] Council boundaries cached (#{boundaries['features']&.size || 0} councils)"
        boundaries.to_json
      rescue => e
        Rails.logger.error "[warm_cache] Council GeoJSON pre-warm failed: #{e.message}"
        nil
      end
    end
  end
end
