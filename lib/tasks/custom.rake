desc "Verify all DB councils have a matching boundary in the ArcGIS GeoJSON"
task verify_council_boundaries: :environment do
  require "open-uri"

  puts "Fetching council boundaries from ArcGIS…"
  raw = URI.open(
    StatsController::COUNCIL_GEOJSON_URL,
    read_timeout: 20,
    "User-Agent" => "WhoFixesThis/1.0"
  ).read

  boundaries = StatsController.council_boundaries(raw, Council.all.group_by(&:county))
  matched_names = boundaries["features"].map { |f| f.dig("properties", "council_name") }.compact

  unmatched = Council.all.map(&:name) - matched_names
  if unmatched.any?
    puts "\u26a0\ufe0f  Unmatched councils (will be missing from geolocation):"
    unmatched.each { |name| puts "  - #{name}" }
    exit 1
  else
    puts "\u2705 All #{Council.count} councils matched successfully"
  end
rescue => e
  puts "\u274c Failed to fetch boundaries: #{e.message}"
  exit 1
end
