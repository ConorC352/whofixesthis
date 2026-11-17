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

    # Top category per county (for the county cards)
    @county_top = {}
    COUNTIES_ORDERED.each do |county|
      top = Lookup.top_categories_for(county, limit: 3)
      @county_top[county] = top if top.any?
    end

    @county_totals = Lookup.county_totals
  end
end
