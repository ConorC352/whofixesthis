class ProblemsController < ApplicationController
  helper_method :location_params

  PRIORITY_CATEGORY_NAMES = ["Electricity Outage/Fault", "Water Supply Issues"].freeze

  def index
    @counties = COUNTIES_ORDERED
    @county_browse = true
    @categories = ordered_categories

    @matched_county, @county_councils, @selected_council = resolve_location(params[:county], params[:council_id])
    @needs_council_selection = @county_councils.size > 1 && @selected_council.nil?
    @show_categories = !@needs_council_selection
    @county_unmatched = params[:county].present? && @matched_county.nil?

    if @matched_county && @show_categories
      category_ids = @categories.map(&:id)
      counts = Agency.left_outer_joins(:problem_categories, :council)
                     .where(problem_categories: { id: category_ids })
      counts = if @selected_council
                 counts.where(national: true).or(counts.where(council_id: @selected_council.id))
               else
                 counts.where(national: true).or(counts.where(councils: { county: @matched_county }))
               end
      @category_counts = counts.group("problem_categories.id").distinct.count("agencies.id")
    else
      @category_counts = {}
    end
  end

  def guide
    @counties = COUNTIES_ORDERED
    @selected_category = ProblemCategory.find_by(id: params[:category_id])
    @county_browse = true

    @matched_county, @county_councils, @selected_council = resolve_location(params[:county], params[:council_id])
    @needs_council_selection = @county_councils.size > 1 && @selected_council.nil?
    @county_unmatched = params[:county].present? && @matched_county.nil?

    return redirect_to problem_path(@selected_category, location_params.except(:council_id).merge(flow: "guided")) if @selected_category&.national_only?

    @categories = ordered_categories
  end

  def show
    @category = ProblemCategory.find(params[:id])
    @guided = params[:flow] == "guided"
    @national_only = @category.national_only?
    @local_filtered = false

    @matched_county, @county_councils, @selected_council = resolve_location(params[:county], params[:council_id])
    @needs_council_selection = @county_councils.size > 1 && @selected_council.nil?

    base = Agency.joins(:problem_categories)
                 .where(problem_categories: { id: @category.id })
                 .includes(:council)
                 .distinct

    national_agencies = base.national

    if @national_only
      @agencies = national_agencies.to_a
      Lookup.create(county: @matched_county || Lookup::NATIONAL_COUNTY, problem_category: @category)
    elsif @needs_council_selection
      target = @guided ? root_path(location_params.merge(category_id: @category.id)) : browse_path(location_params)
      return redirect_to target
    elsif @matched_county
      local = if @selected_council
                base.local.where(council_id: @selected_council.id)
              else
                base.local.joins(:council).where(councils: { county: @matched_county })
              end
      if local.any?
        @agencies = local.to_a + national_agencies.to_a
        @local_filtered = true
      else
        @agencies = national_agencies.to_a
        @no_local_area = @selected_council&.name || @matched_county
      end
      Lookup.create(county: @matched_county, problem_category: @category)
    else
      @agencies = base.to_a
    end
  end

  private

  def ordered_categories
    ProblemCategory.order(
      Arel.sql("CASE name WHEN 'Electricity Outage/Fault' THEN 0 WHEN 'Water Supply Issues' THEN 1 ELSE 2 END"),
      :id
    ).includes(:agencies).to_a
  end

  def location_params
    {
      county: @matched_county,
      council_id: @selected_council&.id,
      browse: "county",
      flow: ("guided" if @guided)
    }.compact
  end

  def resolve_location(county_param, council_id)
    county = county_param.to_s.presence
    county = nil unless COUNTIES_ORDERED.include?(county.to_s)
    return [nil, [], nil] unless county

    councils = Council.where(county: county).order(:name).to_a
    selected = councils.find { |council| council.id.to_s == council_id.to_s }
    selected ||= councils.first if councils.one?

    [county, councils, selected]
  end
end
