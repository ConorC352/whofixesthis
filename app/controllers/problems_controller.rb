class ProblemsController < ApplicationController
  # Maps Eircode routing keys (first 3 chars) to county/council names
  EIRCODE_TO_COUNTY = {
    # Dublin
    "D01" => "Dublin", "D02" => "Dublin", "D03" => "Dublin", "D04" => "Dublin",
    "D05" => "Dublin", "D06" => "Dublin", "D07" => "Dublin", "D08" => "Dublin",
    "D09" => "Dublin", "D10" => "Dublin", "D11" => "Dublin", "D12" => "Dublin",
    "D13" => "Dublin", "D14" => "Dublin", "D15" => "Dublin", "D16" => "Dublin",
    "D17" => "Dublin", "D18" => "Dublin", "D20" => "Dublin", "D22" => "Dublin",
    "D24" => "Dublin",
    # Cork
    "T12" => "Cork", "T23" => "Cork", "P12" => "Cork", "P14" => "Cork",
    "P17" => "Cork", "P24" => "Cork", "P25" => "Cork", "P31" => "Cork",
    "P32" => "Cork", "P36" => "Cork", "P43" => "Cork", "P47" => "Cork",
    "P51" => "Cork", "P56" => "Cork", "P61" => "Cork", "P72" => "Cork",
    "P75" => "Cork", "P81" => "Cork", "P85" => "Cork",
    # Galway
    "H91" => "Galway", "H53" => "Galway", "H54" => "Galway", "H62" => "Galway",
    "H65" => "Galway", "H71" => "Galway",
    # Limerick
    "V94" => "Limerick", "V35" => "Limerick", "V42" => "Limerick",
    # Waterford
    "X91" => "Waterford", "X35" => "Waterford", "X42" => "Waterford",
    # Wicklow
    "A67" => "Wicklow", "A63" => "Wicklow", "A98" => "Wicklow",
    # Kildare
    "W91" => "Kildare", "W12" => "Kildare", "R51" => "Kildare",
    # Wexford
    "Y21" => "Wexford", "Y25" => "Wexford", "Y34" => "Wexford",
    # Laois
    "R32" => "Laois", "R14" => "Laois",
    # Fingal (North County Dublin)
    "K32" => "Dublin", "K36" => "Dublin", "K67" => "Dublin", "K78" => "Dublin",
  }.freeze

  def index
    @categories = ProblemCategory.all
    @selected_category = params[:category_id]
    @eircode = params[:eircode].to_s.strip.upcase
    @matched_council = nil

    if @selected_category.present?
      agencies = Agency.joins(:problem_categories)
                       .where(problem_categories: { id: @selected_category })
                       .includes(:council)
                       .distinct

      if @eircode.present?
        routing_key = @eircode.gsub(/\s+/, "")[0..2]
        county = EIRCODE_TO_COUNTY[routing_key]

        if county
          local = agencies.joins(:council).where(councils: { county: county })
          if local.any?
            @matched_council = local.first.council.name
            @agencies = local
            @eircode_unmatched = false
          else
            @agencies = agencies
            @eircode_unmatched = true
          end
        else
          @agencies = agencies
          @eircode_unmatched = true
        end
      else
        @agencies = agencies
      end
    else
      @agencies = []
    end
  end

  def show
    @category = ProblemCategory.find(params[:id])
    @agencies = @category.agencies
  end
end
