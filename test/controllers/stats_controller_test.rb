require "test_helper"
require "stringio"

class StatsControllerTest < ActionDispatch::IntegrationTest
  test "canonicalises Cork from the GADM Irish-language name" do
    geojson = {
      "type" => "FeatureCollection",
      "features" => [
        {
          "type" => "Feature",
          "properties" => {
            "NAME_1" => "NA",
            "VARNAME_1" => "Corcaigh",
            "HASC_1" => "IE.CK"
          },
          "geometry" => nil
        }
      ]
    }.to_json

    data = StatsController.canonicalise_county_names(geojson)

    assert_equal "Cork", data.dig("features", 0, "properties", "NAME_1")
  end

  test "leaves normal county names unchanged" do
    geojson = {
      "type" => "FeatureCollection",
      "features" => [
        {
          "type" => "Feature",
          "properties" => {
            "NAME_1" => "Dublin",
            "VARNAME_1" => "BaileÁthaCliath"
          },
          "geometry" => nil
        }
      ]
    }.to_json

    data = StatsController.canonicalise_county_names(geojson)

    assert_equal "Dublin", data.dig("features", 0, "properties", "NAME_1")
  end

  test "council boundaries map official names to councils and counties" do
    fingal = Council.create!(name: "Fingal County Council", county: "Dublin", website: "https://www.fingal.ie")
    galway_city = Council.create!(name: "Galway City Council", county: "Galway", website: "https://www.galwaycity.ie")
    galway_county = Council.create!(name: "Galway County Council", county: "Galway", website: "https://www.galway.ie")
    kildare = Council.create!(name: "Kildare County Council", county: "Kildare", website: "https://www.kildare.ie")
    limerick = Council.create!(name: "Limerick City & County Council", county: "Limerick", website: "https://www.limerick.ie")

    councils = {
      "type" => "FeatureCollection",
      "features" => [
        { "type" => "Feature", "properties" => { "ENGLISH" => "DUBLIN CITY COUNCIL", "COUNTY" => "DUBLIN" }, "geometry" => nil },
        { "type" => "Feature", "properties" => { "ENGLISH" => "FINGAL COUNTY COUNCIL", "COUNTY" => "DUBLIN" }, "geometry" => nil },
        { "type" => "Feature", "properties" => { "ENGLISH" => "GALWAY CITY COUNCIL", "COUNTY" => "GALWAY" }, "geometry" => nil },
        { "type" => "Feature", "properties" => { "ENGLISH" => "GALWAY COUNTY COUNCIL", "COUNTY" => "GALWAY" }, "geometry" => nil },
        { "type" => "Feature", "properties" => { "ENGLISH" => "KILDARE COUNTY COUNCIL", "COUNTY" => "KILDARE" }, "geometry" => nil },
        { "type" => "Feature", "properties" => { "ENGLISH" => "LIMERICK CITY AND COUNTY COUNCIL", "COUNTY" => "LIMERICK" }, "geometry" => nil }
      ]
    }.to_json

    data = StatsController.council_boundaries(councils, Council.all.group_by(&:county))
    by_council = data["features"].index_by { |feature| feature.dig("properties", "council_name") }

    assert_equal "Dublin", by_council["Dublin City Council"].dig("properties", "county")
    assert_equal fingal.id, by_council["Fingal County Council"].dig("properties", "council_id")
    assert_equal galway_city.id, by_council["Galway City Council"].dig("properties", "council_id")
    assert_equal galway_county.id, by_council["Galway County Council"].dig("properties", "council_id")
    assert_equal kildare.id, by_council["Kildare County Council"].dig("properties", "council_id")
    assert_equal "Limerick", by_council["Limerick City & County Council"].dig("properties", "county")
    assert_equal limerick.id, by_council["Limerick City & County Council"].dig("properties", "council_id")
  end

  test "stats page includes Cork lookup data" do
    Lookup.create!(county: "Cork", problem_category: problem_categories(:potholes))

    get stats_path

    assert_response :success
    assert_equal 1, data_value("county-map-stats-value").dig("Cork", "total")
  end

  test "national lookups count nationally without appearing as a county" do
    Lookup.create!(county: Lookup::NATIONAL_COUNTY, problem_category: problem_categories(:potholes), created_at: 1.week.ago)

    get stats_path

    assert_response :success

    national_series = data_value("trend-chart-national-series-value")
    national_potholes = national_series.find { |series| series["name"] == "Pothole & Road Damage" }
    assert_equal(1, national_potholes["data"].sum { |point| point["y"] })

    selector_values = response.body.scan(/<option value="([^"]+)">/).flatten
    assert_not_includes selector_values, Lookup::NATIONAL_COUNTY

    county_series = data_value("trend-chart-county-series-value")
    assert_not_includes county_series.keys, Lookup::NATIONAL_COUNTY
  end

  test "county report link starts from the browse page" do
    get stats_path

    assert_response :success
    assert_select "a#county-report-link[href=?][data-county-map-target=?]", browse_path, "reportLink"
    assert_equal browse_path, css_select("[data-county-map-report-base-path-value]").first["data-county-map-report-base-path-value"]
  end

  test "stats page aggregates county totals and weekly trends from one dataset" do
    potholes = problem_categories(:potholes)
    drainage = problem_categories(:drainage)

    Lookup.create!(county: "Cork", problem_category: potholes, created_at: 1.week.ago)
    Lookup.create!(county: "Cork", problem_category: potholes, created_at: 1.week.ago)
    Lookup.create!(county: "Cork", problem_category: drainage, created_at: 2.weeks.ago)
    Lookup.create!(county: "Dublin", problem_category: potholes, created_at: 1.week.ago)

    get stats_path

    assert_response :success

    county_stats = data_value("county-map-stats-value")
    assert_equal 3, county_stats.dig("Cork", "total")
    assert_equal "Pothole & Road Damage", county_stats.dig("Cork", "top", 0, "name")
    assert_equal 2, county_stats.dig("Cork", "top", 0, "count")
    assert_equal 1, county_stats.dig("Dublin", "total")

    county_series = data_value("trend-chart-county-series-value")
    county_selector_values = css_select("#trend-county option").map { |option| option["value"] }

    assert_equal "national", county_selector_values.first
    assert_equal ["Cork", "Dublin"], county_selector_values[1, 2]
    assert_equal (StatsController::COUNTIES_ORDERED - ["Cork", "Dublin"]).sort, county_selector_values[3..].sort
    assert_equal StatsController::COUNTIES_ORDERED.sort, county_series.keys.sort
    assert_equal(0, county_series["Galway"].sum { |series| series["data"].sum { |point| point["y"] } })

    assert_equal "Pothole & Road Damage", county_series["Cork"].first["name"]
    cork_potholes = county_series["Cork"].find { |series| series["name"] == "Pothole & Road Damage" }
    assert_equal(2, cork_potholes["data"].sum { |point| point["y"] })

    national_series = data_value("trend-chart-national-series-value")
    national_potholes = national_series.find { |series| series["name"] == "Pothole & Road Damage" }
    assert_equal(3, national_potholes["data"].sum { |point| point["y"] })
    national_totals = national_series.map { |series| series["data"].sum { |point| point["y"] } }
    assert_equal national_totals.sort.reverse, national_totals
    assert_equal "Pothole & Road Damage", national_series.first["name"]

    category_selector_values = css_select("#trend-category option").map { |option| option["value"] }
    assert_equal ["all"] + national_series.map { |series| series["name"] }, category_selector_values
  end

  test "counties geojson does not clear the cache on every request" do
    raw_geojson = { "type" => "FeatureCollection", "features" => [] }.to_json
    original_uri_open = URI.method(:open)
    original_cache_delete = Rails.cache.method(:delete)
    delete_called = false

    URI.define_singleton_method(:open) { |*| StringIO.new(raw_geojson) }
    Rails.cache.define_singleton_method(:delete) { |*| delete_called = true }

    begin
      get counties_geojson_path
    ensure
      URI.define_singleton_method(:open, original_uri_open)
      Rails.cache.define_singleton_method(:delete, original_cache_delete)
    end

    assert_response :success
    assert_not delete_called
  end

  test "stats page loads map and chart assets" do
    get stats_path

    assert_select "link[href*=leaflet]"
    assert_select "script[src*=leaflet]"
    assert_select "script[src*=apexcharts]"
    assert_select "[data-controller='county-map']"
    assert_select "[data-controller='trend-chart']"
  end

  test "home page does not load map and chart assets" do
    get root_path

    assert_select "link[href*=leaflet]", count: 0
    assert_select "script[src*=leaflet]", count: 0
    assert_select "script[src*=apexcharts]", count: 0
  end

  private

  def data_value(attribute)
    JSON.parse(css_select("[data-#{attribute}]").first["data-#{attribute}"])
  end
end
