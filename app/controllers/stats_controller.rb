class StatsController < ApplicationController
  require 'json'
  require 'open-uri'

  COUNTY_NAME_ALIASES = {
    "Corcaigh" => "Cork"
  }.freeze

  def self.canonicalise_county_names(geojson)
    data = JSON.parse(geojson)

    data.fetch("features", []).each do |feature|
      props = feature["properties"] || {}
      canonical = COUNTY_NAME_ALIASES[props["VARNAME_1"].to_s]
      props["NAME_1"] = canonical if canonical
    end

    data
  end

  def index
    @categories = ProblemCategory.order(:id).index_by(&:id)

    counts_by_county_and_category = Lookup.group(:county, :problem_category_id).count
    counts_by_category = Hash.new(0)
    counts_by_county = Hash.new(0)
    counts_by_county_category = Hash.new { |h, county| h[county] = Hash.new(0) }

    counts_by_county_and_category.each do |(county, category_id), count|
      counts_by_category[category_id] += count
      counts_by_county[county] += count
      counts_by_county_category[county][category_id] += count
    end

    @total_lookups = counts_by_category.values.sum
    @national_top = top_categories(counts_by_category, limit: 6)
    @trend_counties = COUNTIES_ORDERED.sort_by do |county|
      total = counts_by_county[county]
      [total.positive? ? 0 : 1, -total, county]
    end

    county_map_data = {}
    COUNTIES_ORDERED.each do |county|
      total = counts_by_county[county]
      next unless total.positive?

      top = top_categories(counts_by_county_category[county], limit: 3)
      county_map_data[county] = {
        total: total,
        top: top.map { |cat_id, count|
          { name: @categories[cat_id]&.name, count: count }
        }.compact
      }
    end
    @county_map_json = county_map_data.to_json

    # ── Trend chart data ─────────────────────────────────────────────────
    all_weeks = (0..25).map { |i| (25 - i).weeks.ago.beginning_of_week.to_date }

    weekly = Hash.new { |h, category_id| h[category_id] = Hash.new(0) }
    county_weekly_counts = Hash.new do |h, county|
      h[county] = Hash.new { |by_category, category_id| by_category[category_id] = Hash.new(0) }
    end

    Lookup.where(created_at: 26.weeks.ago..)
          .pluck(:county, :problem_category_id, :created_at)
          .each do |county, category_id, timestamp|
      week = timestamp.to_date.beginning_of_week
      weekly[category_id][week] += 1
      county_weekly_counts[county][category_id][week] += 1
    end

    build_series = lambda do |counts|
      @categories.sort_by { |id, _category| [-counts[id].values.sum, id] }.map do |id, category|
        {
          name: category.name,
          data: all_weeks.map { |week| { x: week.iso8601, y: counts[id][week] } }
        }
      end
    end

    @trend_series = build_series.call(weekly)
    county_weekly = {}
    COUNTIES_ORDERED.each do |county|
      county_weekly[county] = build_series.call(county_weekly_counts[county])
    end

    @trend_series_json  = @trend_series.to_json
    @county_weekly_json = county_weekly.to_json
  end

  # Proxy the GeoJSON server-side to avoid browser CORS restrictions
  def counties_geojson
    geojson = Rails.cache.fetch("ireland_counties_geojson:v2", expires_in: 24.hours) do
      sources = [
        "https://geodata.ucdavis.edu/gadm/gadm4.1/json/gadm41_IRL_1.json",
        "https://raw.githubusercontent.com/deldersveld/topojson/master/countries/ireland/ireland-counties.json",
      ]
      raw = sources.lazy.map { |url|
        begin
          Rails.logger.info "Fetching county GeoJSON from #{url}"
          URI.open(url, read_timeout: 15, "User-Agent" => "WhoFixesThis/1.0").read
        rescue StandardError => e
          Rails.logger.warn "GeoJSON fetch failed: #{e.message}"
          nil
        end
      }.find(&:itself)

      self.class.canonicalise_county_names(raw).to_json if raw
    end

    if geojson
      render json: geojson, content_type: "application/geo+json"
    else
      render json: { error: "unavailable" }, status: :service_unavailable
    end
  end

  private

  def top_categories(counts, limit:)
    counts.sort_by { |category_id, count| [-count, category_id] }.first(limit).to_h
  end
end
