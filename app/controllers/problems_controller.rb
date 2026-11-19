class ProblemsController < ApplicationController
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

  def index
    @eircode = params[:eircode].to_s.strip.upcase
    @categories = ProblemCategory.order(:id)
    @matched_county = nil
    @matched_council = nil
    @eircode_unmatched = false

    if @eircode.present?
      routing_key = @eircode.gsub(/\s+/, "")[0..2]
      @matched_county = EIRCODE_TO_COUNTY[routing_key]

      if @matched_county
        @matched_council = Council.find_by(county: @matched_county)
        @category_counts = @categories.each_with_object({}) do |cat, h|
          local = cat.agencies.joins(:council).where(councils: { county: @matched_county }).count
          national = cat.agencies.where(national: true).count
          h[cat.id] = local + national
        end
      else
        @eircode_unmatched = true
        @category_counts = {}
      end
    end
  end

  def show
    @category = ProblemCategory.find(params[:id])
    @eircode = params[:eircode].to_s.strip.upcase
    @matched_county = nil
    @matched_council = nil
    @local_filtered = false
    @eircode_unmatched = false

    if @eircode.present?
      routing_key = @eircode.gsub(/\s+/, "")[0..2]
      @matched_county = EIRCODE_TO_COUNTY[routing_key]
      @matched_council = Council.find_by(county: @matched_county) if @matched_county
      @eircode_unmatched = !@matched_county
    end

    base = Agency.joins(:problem_categories)
                 .where(problem_categories: { id: @category.id })
                 .includes(:council)
                 .distinct

    national_agencies = base.national

    if @matched_county
      local = base.local.joins(:council).where(councils: { county: @matched_county })
      if local.any?
        @agencies = local.to_a + national_agencies.to_a
        @local_filtered = true
      else
        @agencies = national_agencies.to_a
        @matched_council = nil
      end
      # Track anonymous lookup (county + category only, no Eircode stored)
      Lookup.create(county: @matched_county, problem_category: @category)
    else
      @agencies = base.to_a
    end
  end
end
