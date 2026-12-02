class StatsController < ApplicationController
  require "json"
  require "open-uri"

  COUNTY_NAME_ALIASES = {
    "Corcaigh" => "Cork"
  }.freeze

  COUNTY_GEOJSON_URL = "https://geodata.ucdavis.edu/gadm/gadm4.1/json/gadm41_IRL_1.json"
  COUNCIL_GEOJSON_URL = "https://services-eu1.arcgis.com/FH5XCsx8rYXqnjF5/arcgis/rest/services/Administrative_Areas_Ungeneralised/FeatureServer/0/query?where=1%3D1&outFields=ENGLISH%2CCOUNTY%2CCC_ID&returnGeometry=true&outSR=4326&f=geojson&maxAllowableOffset=0.001"

  def self.canonicalise_county_names(geojson)
    data = JSON.parse(geojson)

    data.fetch("features", []).each do |feature|
      props = feature["properties"] || {}
      canonical = COUNTY_NAME_ALIASES[props["VARNAME_1"].to_s]
      props["NAME_1"] = canonical if canonical
    end

    data
  end

  def self.council_boundaries(councils_geojson, councils_by_county)
    councils = JSON.parse(councils_geojson)
    councils_by_name = councils_by_county.values.flatten.index_by do |council|
      normalise_council_name(council.name)
    end

    features = councils.fetch("features", []).filter_map do |feature|
      props = feature["properties"] || {}
      council = councils_by_name[normalise_council_name(props["ENGLISH"])]
      county = COUNTIES_ORDERED.find { |candidate| candidate.casecmp?(props["COUNTY"].to_s) }
      next unless council && county

      feature["properties"] = {
        "county" => county,
        "council_id" => council.id,
        "council_name" => council.name
      }
      feature
    end

    { "type" => "FeatureCollection", "features" => features }
  end

  def self.normalise_council_name(name)
    name.to_s.downcase.gsub(/\s+and\s+/, " & ").squeeze(" ").strip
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
        COUNTY_GEOJSON_URL,
        "https://raw.githubusercontent.com/deldersveld/topojson/master/countries/ireland/ireland-counties.json",
      ]
      raw = sources.lazy.map { |url| fetch_geojson(url) }.find(&:itself)

      self.class.canonicalise_county_names(raw).to_json if raw
    end

    render_geojson(geojson)
  end

  def councils_geojson
    geojson = Rails.cache.fetch("ireland_council_boundaries_geojson:v2", expires_in: 24.hours) do
      councils_raw = fetch_geojson(COUNCIL_GEOJSON_URL)

      if councils_raw
        boundaries = self.class.council_boundaries(councils_raw, Council.all.group_by(&:county))
        boundaries.to_json
      else
        Rails.logger.error "[councils_geojson] ArcGIS endpoint unavailable — geolocation will degrade to Eircode fallback"
        nil
      end
    end

    render_geojson(geojson)
  end

  private

  def fetch_geojson(url)
    Rails.logger.info "Fetching GeoJSON from #{url}"

    2.times do |attempt|
      begin
        return URI.open(url, open_timeout: 10, read_timeout: 20, "User-Agent" => "WhoFixesThis/1.0").read
      rescue StandardError => e
        Rails.logger.warn "GeoJSON fetch failed (attempt #{attempt + 1}): #{e.message}"
        sleep 0.5 if attempt.zero?
      end
    end

    nil
  end

  def render_geojson(geojson)
    if geojson
      render json: geojson, content_type: "application/geo+json"
    else
      render json: { error: "unavailable" }, status: :service_unavailable
    end
  end

  def top_categories(counts, limit:)
    counts.sort_by { |category_id, count| [-count, category_id] }.first(limit).to_h
  end
end
