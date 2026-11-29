class ProblemsController < ApplicationController
  helper_method :location_params

  EIRCODE_TO_COUNTY = {
    # Dublin city (D-prefix)
    "D01" => "Dublin", "D02" => "Dublin", "D03" => "Dublin", "D04" => "Dublin",
    "D05" => "Dublin", "D06" => "Dublin", "D07" => "Dublin", "D08" => "Dublin",
    "D09" => "Dublin", "D10" => "Dublin", "D11" => "Dublin", "D12" => "Dublin",
    "D13" => "Dublin", "D14" => "Dublin", "D15" => "Dublin", "D16" => "Dublin",
    "D17" => "Dublin", "D18" => "Dublin", "D20" => "Dublin", "D22" => "Dublin",
    "D24" => "Dublin",
    # Fingal (North County Dublin)
    "K32" => "Dublin", "K36" => "Dublin", "K67" => "Dublin", "K78" => "Dublin",
    # Dún Laoghaire-Rathdown
    "A94" => "Dublin", "A96" => "Dublin",

    # Cork city & county
    "T12" => "Cork", "T23" => "Cork",
    "P12" => "Cork", "P14" => "Cork", "P17" => "Cork", "P24" => "Cork",
    "P25" => "Cork", "P31" => "Cork", "P32" => "Cork", "P36" => "Cork",
    "P43" => "Cork", "P47" => "Cork", "P51" => "Cork", "P56" => "Cork",
    "P61" => "Cork", "P72" => "Cork", "P75" => "Cork", "P81" => "Cork", "P85" => "Cork",

    # Galway city & county
    "H91" => "Galway", "H53" => "Galway", "H54" => "Galway", "H62" => "Galway",
    "H65" => "Galway", "H71" => "Galway",

    # Limerick city & county
    "V94" => "Limerick", "V35" => "Limerick", "V42" => "Limerick",

    # Waterford city & county
    "X91" => "Waterford", "X35" => "Waterford", "X42" => "Waterford",

    # Wicklow
    "A63" => "Wicklow", "A67" => "Wicklow", "A98" => "Wicklow",

    # Kildare
    "W91" => "Kildare", "W12" => "Kildare", "W23" => "Kildare", "W34" => "Kildare",

    # Wexford
    "Y21" => "Wexford", "Y25" => "Wexford", "Y34" => "Wexford", "Y35" => "Wexford",

    # Laois
    "R14" => "Laois", "R32" => "Laois",

    # Kerry
    "V92" => "Kerry", "V23" => "Kerry", "V93" => "Kerry",

    # Clare
    "V95" => "Clare", "V14" => "Clare",

    # Tipperary
    "E25" => "Tipperary", "E34" => "Tipperary", "E41" => "Tipperary",
    "E45" => "Tipperary", "E53" => "Tipperary", "E91" => "Tipperary",

    # Meath
    "A82" => "Meath", "A84" => "Meath", "A85" => "Meath", "A86" => "Meath", "C15" => "Meath",

    # Louth
    "A91" => "Louth", "A92" => "Louth",

    # Cavan
    "H12" => "Cavan",

    # Monaghan
    "H18" => "Monaghan",

    # Donegal
    "F92" => "Donegal", "F93" => "Donegal", "F94" => "Donegal",

    # Mayo
    "F12" => "Mayo", "F23" => "Mayo", "F26" => "Mayo", "F28" => "Mayo",
    "F31" => "Mayo", "F35" => "Mayo",

    # Sligo
    "F91" => "Sligo",

    # Roscommon
    "F42" => "Roscommon", "F45" => "Roscommon",

    # Leitrim
    "N41" => "Leitrim",

    # Longford
    "N39" => "Longford",

    # Westmeath
    "N37" => "Westmeath", "N91" => "Westmeath",

    # Offaly
    "R35" => "Offaly", "R42" => "Offaly",

    # Carlow
    "R21" => "Carlow", "R93" => "Carlow",

    # Kilkenny
    "R95" => "Kilkenny", "R51" => "Kilkenny",
  }.freeze

  PRIORITY_CATEGORY_NAMES = ["Electricity Outage/Fault", "Water Supply Issues"].freeze

  def index
    @eircode = params[:eircode].to_s.strip.upcase
    @counties = COUNTIES_ORDERED
    @county_browse = params[:browse].to_s == "county" || (@eircode.blank? && params[:county].present?)
    @categories = ordered_categories

    @matched_county, @county_councils, @selected_council = resolve_location(@eircode, params[:county], params[:council_id])
    @needs_council_selection = @county_councils.size > 1 && @selected_council.nil?
    @show_categories = !@needs_council_selection
    @eircode_unmatched = @eircode.present? && @matched_county.nil?
    @county_unmatched = @county_browse && params[:county].present? && @matched_county.nil?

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
    @eircode = params[:eircode].to_s.strip.upcase
    @counties = COUNTIES_ORDERED
    @selected_category = ProblemCategory.find_by(id: params[:category_id])
    @county_browse = params[:browse].to_s == "county" || (@eircode.blank? && params[:county].present?)

    @matched_county, @county_councils, @selected_council = resolve_location(@eircode, params[:county], params[:council_id])
    @needs_council_selection = @county_councils.size > 1 && @selected_council.nil?
    @eircode_unmatched = @eircode.present? && @matched_county.nil?
    @county_unmatched = @county_browse && params[:county].present? && @matched_county.nil?

    return redirect_to problem_path(@selected_category, location_params.except(:council_id).merge(flow: "guided")) if @selected_category&.national_only?

    @categories = ordered_categories
  end

  def show
    @category = ProblemCategory.find(params[:id])
    @guided = params[:flow] == "guided"
    @national_only = @category.national_only?
    @eircode = params[:eircode].to_s.strip.upcase
    @county_browse = params[:browse].to_s == "county" || (@eircode.blank? && params[:county].present?)
    @local_filtered = false

    @matched_county, @county_councils, @selected_council = resolve_location(@eircode, params[:county], params[:council_id])
    @needs_council_selection = @county_councils.size > 1 && @selected_council.nil?
    @eircode_unmatched = @eircode.present? && @matched_county.nil?
    @county_unmatched = @county_browse && params[:county].present? && @matched_county.nil?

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
      eircode: @eircode.presence,
      county: @matched_county,
      council_id: @selected_council&.id,
      browse: ("county" if @county_browse),
      flow: ("guided" if @guided)
    }.compact
  end

  def resolve_location(eircode, county_param, council_id)
    if eircode.present?
      county = EIRCODE_TO_COUNTY[eircode.gsub(/\s+/, "")[0..2]]
    else
      county = county_param.to_s.presence
      county = nil unless COUNTIES_ORDERED.include?(county)
    end
    return [nil, [], nil] unless county

    councils = Council.where(county: county).order(:name).to_a
    selected = councils.find { |council| council.id.to_s == council_id.to_s }
    selected ||= councils.first if councils.one?

    [county, councils, selected]
  end
end
