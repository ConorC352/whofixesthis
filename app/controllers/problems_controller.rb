class ProblemsController < ApplicationController
  EIRCODE_TO_COUNTY = {
    "D01" => "Dublin", "D02" => "Dublin", "D03" => "Dublin", "D04" => "Dublin",
    "D05" => "Dublin", "D06" => "Dublin", "D07" => "Dublin", "D08" => "Dublin",
    "D09" => "Dublin", "D10" => "Dublin", "D11" => "Dublin", "D12" => "Dublin",
    "D13" => "Dublin", "D14" => "Dublin", "D15" => "Dublin", "D16" => "Dublin",
    "D17" => "Dublin", "D18" => "Dublin", "D20" => "Dublin", "D22" => "Dublin",
    "D24" => "Dublin",
    "T12" => "Cork", "T23" => "Cork", "P12" => "Cork", "P14" => "Cork",
    "P17" => "Cork", "P24" => "Cork", "P25" => "Cork", "P31" => "Cork",
    "P32" => "Cork", "P36" => "Cork", "P43" => "Cork", "P47" => "Cork",
    "P51" => "Cork", "P56" => "Cork", "P61" => "Cork", "P72" => "Cork",
    "P75" => "Cork", "P81" => "Cork", "P85" => "Cork",
    "H91" => "Galway", "H53" => "Galway", "H54" => "Galway", "H62" => "Galway",
    "H65" => "Galway", "H71" => "Galway",
    "V94" => "Limerick", "V35" => "Limerick", "V42" => "Limerick",
    "X91" => "Waterford", "X35" => "Waterford", "X42" => "Waterford",
    "A67" => "Wicklow", "A63" => "Wicklow", "A98" => "Wicklow",
    "W91" => "Kildare", "W12" => "Kildare", "R51" => "Kildare",
    "Y21" => "Wexford", "Y25" => "Wexford", "Y34" => "Wexford",
    "R32" => "Laois", "R14" => "Laois",
    "K32" => "Dublin", "K36" => "Dublin", "K67" => "Dublin", "K78" => "Dublin",
  }.freeze

  def index
    @eircode = params[:eircode].to_s.strip.upcase
    @selected_category = params[:category_id]
    @categories = ProblemCategory.all
    @agencies = []
    @matched_county = nil
    @matched_council = nil

    if @eircode.present?
      routing_key = @eircode.gsub(/\s+/, "")[0..2]
      @matched_county = EIRCODE_TO_COUNTY[routing_key]

    if @matched_county
      @matched_council = Council.find_by(county: @matched_county)
      @eircode_unmatched = false
      # Precompute location-aware counts for category cards
      @category_counts = @categories.each_with_object({}) do |cat, h|
        local = cat.agencies.joins(:council).where(councils: { county: @matched_county }).count
        h[cat.id] = local > 0 ? local : cat.agencies.count
      end
    else
      @eircode_unmatched = true
      @category_counts = {}
    end

      if @selected_category.present?
        agencies = Agency.joins(:problem_categories)
                         .where(problem_categories: { id: @selected_category })
                         .includes(:council)
                         .distinct

        if @matched_county
          local = agencies.joins(:council).where(councils: { county: @matched_county })
          if local.any?
            @agencies = local
            @local_filtered = true
          else
            @agencies = agencies
            @local_filtered = false
            @matched_council = nil  # don't claim it's local when it isn't
          end
        else
          @agencies = agencies
          @local_filtered = false
        end
      end
    end
  end

  def show
    @category = ProblemCategory.find(params[:id])
    @agencies = @category.agencies
  end
end
