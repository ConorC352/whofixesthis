class StatsController < ApplicationController
  require 'open-uri'

  COUNTIES_ORDERED = %w[
    Dublin Cork Galway Limerick Waterford Kildare Meath Wicklow Wexford
    Tipperary Donegal Mayo Kerry Clare Louth Kilkenny Laois Offaly
    Westmeath Roscommon Monaghan Cavan Sligo Leitrim Longford Carlow
  ].freeze

  def index
    @total_lookups = Lookup.count
    @categories = ProblemCategory.all.index_by(&:id)
    @national_top = Lookup.national_top(limit: 6)

    @county_top = {}
    county_map_data = {}

    COUNTIES_ORDERED.each do |county|
      top = Lookup.top_categories_for(county, limit: 3)
      next unless top.any?

      @county_top[county] = top
      total = Lookup.where(county: county).count
      county_map_data[county] = {
        total: total,
        top: top.map { |cat_id, count|
          { name: @categories[cat_id]&.name, count: count }
        }.compact
      }
    end

    @county_totals = Lookup.county_totals
    @county_map_json = county_map_data.to_json
  end

  # Proxy the GeoJSON server-side to avoid browser CORS restrictions
  def counties_geojson
    geojson = Rails.cache.fetch("ireland_counties_geojson", expires_in: 24.hours) do
      sources = [
        "https://raw.githubusercontent.com/krlsrk/ireland_counties/master/data/counties.geojson",
        "https://raw.githubusercontent.com/osm-ie/ireland-data/main/counties.geojson",
      ]
      sources.lazy.map { |url|
        begin
          URI.open(url, read_timeout: 10).read
        rescue StandardError
          nil
        end
      }.find(&:itself)
    end

    if geojson
      render json: geojson, content_type: "application/geo+json"
    else
      render json: { error: "unavailable" }, status: :service_unavailable
    end
  end
end
