class StatsController < ApplicationController
  require 'open-uri'

  COUNTIES_ORDERED = %w[
    Dublin Cork Galway Limerick Waterford Kildare Meath Wicklow Wexford
    Tipperary Donegal Mayo Kerry Clare Louth Kilkenny Laois Offaly
    Westmeath Roscommon Monaghan Cavan Sligo Leitrim Longford Carlow
  ].freeze

  def index
    @total_lookups = Lookup.count
    @categories = ProblemCategory.order(:id).index_by(&:id)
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

    # ── Trend chart data ─────────────────────────────────────────────────
    # Build weekly buckets for the last 26 weeks
    all_weeks = (0..25).map { |i| (25 - i).weeks.ago.beginning_of_week.to_date }

    # Fetch last 6 months of lookups (category + week)
    raw = Lookup.where(created_at: 26.weeks.ago..)
                .pluck(:problem_category_id, :created_at)

    weekly = Hash.new { |h, k| h[k] = Hash.new(0) }
    raw.each { |cat_id, ts| weekly[cat_id][ts.to_date.beginning_of_week] += 1 }

    @trend_series = @categories.map do |id, cat|
      {
        name: cat.name,
        data: all_weeks.map { |w| { x: w.iso8601, y: weekly[id][w] } }
      }
    end

    # County-level weekly data for the filter dropdown
    county_weekly = {}
    COUNTIES_ORDERED.each do |county|
      county_raw = Lookup.where(created_at: 26.weeks.ago.., county: county)
                         .pluck(:problem_category_id, :created_at)
      next if county_raw.empty?

      cw = Hash.new { |h, k| h[k] = Hash.new(0) }
      county_raw.each { |cat_id, ts| cw[cat_id][ts.to_date.beginning_of_week] += 1 }

      county_weekly[county] = @categories.map do |id, cat|
        {
          name: cat.name,
          data: all_weeks.map { |w| { x: w.iso8601, y: cw[id][w] } }
        }
      end
    end

    @trend_series_json  = @trend_series.to_json
    @county_weekly_json = county_weekly.to_json
  end

  # Proxy the GeoJSON server-side to avoid browser CORS restrictions
  def counties_geojson
    # Clear stale cache so new URLs are tried
    Rails.cache.delete("ireland_counties_geojson")

    geojson = Rails.cache.fetch("ireland_counties_geojson", expires_in: 24.hours) do
      sources = [
        "https://geodata.ucdavis.edu/gadm/gadm4.1/json/gadm41_IRL_1.json",
        "https://raw.githubusercontent.com/deldersveld/topojson/master/countries/ireland/ireland-counties.json",
      ]
      sources.lazy.map { |url|
        begin
          Rails.logger.info "Fetching county GeoJSON from #{url}"
          URI.open(url, read_timeout: 15, "User-Agent" => "WhoFixesThis/1.0").read
        rescue StandardError => e
          Rails.logger.warn "GeoJSON fetch failed: #{e.message}"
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
