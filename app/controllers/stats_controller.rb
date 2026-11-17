class StatsController < ApplicationController
  COUNTIES_ORDERED = %w[
    Dublin Cork Galway Limerick Waterford Kildare Meath Wicklow Wexford
    Tipperary Donegal Mayo Kerry Clare Louth Kilkenny Laois Offaly
    Westmeath Roscommon Monaghan Cavan Sligo Leitrim Longford Carlow
  ].freeze

  def index
    @total_lookups = Lookup.count
    @categories = ProblemCategory.all.index_by(&:id)

    @national_top = Lookup.national_top(limit: 6)

    # Build per-county stats for both the map JS and the grid fallback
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
end
