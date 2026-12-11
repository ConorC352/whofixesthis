require "uri"

module ApplicationHelper
  include HeroiconHelper

  PROBLEM_CATEGORY_ICONS = {
    "Electricity Outage/Fault" => "bolt",
    "Water Supply Issues" => "beaker",
    "Pothole & Road Damage" => :pothole,
    "Drainage Issues" => "funnel",
    "Street Lighting" => "light-bulb",
    "Litter & Illegal Dumping" => "trash",
    "Graffiti & Vandalism" => "paint-brush",
    "Parking & Traffic" => "truck",
    "Gas Leak & Gas Network Fault" => "fire",
    "National Road & Motorway Defect" => :motorway,
    "Rail & Level Crossing Fault" => :rail,
    "Flood Defence & Arterial Drainage" => :flood_defence,
    "Serious Environmental Pollution" => "globe-europe-africa"
  }.freeze

  def problem_category_icon(name, css_class: "w-5 h-5")
    icon = PROBLEM_CATEGORY_ICONS.fetch(name, "question-mark-circle")
    return flood_defence_icon(css_class: css_class) if icon == :flood_defence
    return rail_icon(css_class: css_class) if icon == :rail
    return motorway_icon(css_class: css_class) if icon == :motorway
    return pothole_icon(css_class: css_class) if icon == :pothole

    heroicon icon, type: :outline, class: css_class
  end

  def flood_defence_icon(css_class: "w-5 h-5")
    content_tag(:svg, xmlns: "http://www.w3.org/2000/svg", viewBox: "0 0 24 24",
                fill: "none", stroke: "currentColor", "stroke-width": 1.5,
                "stroke-linecap": "round", "stroke-linejoin": "round",
                class: css_class, "aria-hidden": "true") do
      safe_join([
        tag.path(d: "M12 3 5.25 5.7v5.55c0 4.35 2.8 8.1 6.75 9.45 3.95-1.35 6.75-5.1 6.75-9.45V5.7L12 3Z"),
        tag.path(d: "M8.4 12.2c.6-.55 1.2-.55 1.8 0s1.2.55 1.8 0 1.2-.55 1.8 0 1.2.55 1.8 0"),
        tag.path(d: "M8.4 15.4c.6-.55 1.2-.55 1.8 0s1.2.55 1.8 0 1.2-.55 1.8 0 1.2.55 1.8 0")
      ])
    end
  end

  def rail_icon(css_class: "w-5 h-5")
    content_tag(:svg, xmlns: "http://www.w3.org/2000/svg", viewBox: "0 0 24 24",
                fill: "none", stroke: "currentColor", "stroke-width": 1.5,
                "stroke-linecap": "round", "stroke-linejoin": "round",
                class: css_class, "aria-hidden": "true") do
      safe_join([
        tag.path(d: "M7.5 3.75h9A2.25 2.25 0 0 1 18.75 6v7.5a2.25 2.25 0 0 1-2.25 2.25h-9a2.25 2.25 0 0 1-2.25-2.25V6A2.25 2.25 0 0 1 7.5 3.75Z"),
        tag.path(d: "M7.5 8.25h9v3.75h-9z"),
        tag.circle(cx: 8.7, cy: 13.4, r: 0.7, fill: "currentColor", stroke: "none"),
        tag.circle(cx: 15.3, cy: 13.4, r: 0.7, fill: "currentColor", stroke: "none"),
        tag.path(d: "M8.25 15.75 6.75 19.5M15.75 15.75l1.5 3.75M4.5 19.5h15")
      ])
    end
  end

  def motorway_icon(css_class: "w-5 h-5")
    content_tag(:svg, xmlns: "http://www.w3.org/2000/svg", viewBox: "0 0 24 24",
                fill: "none", stroke: "currentColor", "stroke-width": 1.5,
                "stroke-linecap": "round", "stroke-linejoin": "round",
                class: css_class, "aria-hidden": "true") do
      safe_join([
        tag.path(d: "M9.5 3 6.5 21M14.5 3l3 18"),
        tag.path(d: "M3.5 8.5h17M3.5 8.5v3M20.5 8.5v3")
      ])
    end
  end

  def pothole_icon(css_class: "w-5 h-5")
    content_tag(:svg, xmlns: "http://www.w3.org/2000/svg", viewBox: "0 0 24 24",
                fill: "none", stroke: "currentColor", "stroke-width": 1.5,
                "stroke-linecap": "round", "stroke-linejoin": "round",
                class: css_class, "aria-hidden": "true") do
      safe_join([
        tag.path(d: "M4 21 8 3M20 21 16 3"),
        tag.path(d: "M12 3 10.5 7.5l2 1.5-1.5 3 2 1.5-1 4.5")
      ])
    end
  end

  def irish_flag_icon(css_class: "w-5 h-4 inline-block rounded-sm")
    content_tag(:svg, xmlns: "http://www.w3.org/2000/svg", viewBox: "0 0 30 20",
                class: css_class, "aria-label": "Ireland", role: "img") do
      safe_join([
        tag.rect(x: "0",  y: "0", width: "10", height: "20", fill: "#169b62"),
        tag.rect(x: "10", y: "0", width: "10", height: "20", fill: "#ffffff"),
        tag.rect(x: "20", y: "0", width: "10", height: "20", fill: "#ff883e"),
      ])
    end
  end

  def x_icon(css_class: "w-4 h-4")
    content_tag(:svg, xmlns: "http://www.w3.org/2000/svg", viewBox: "0 0 24 24",
                 fill: "currentColor", class: css_class, "aria-hidden": "true") do
      tag.path(d: "M18.244 2.25h3.308l-7.227 8.26 8.502 11.24H16.17l-4.714-6.231-5.401 6.231H2.746l7.73-8.835L1.254 2.25H8.08l4.253 5.622zm-1.161 17.52h1.833L7.084 4.126H5.117z")
    end
  end

  def bluesky_icon(css_class: "w-4 h-4")
    content_tag(:svg, xmlns: "http://www.w3.org/2000/svg", viewBox: "0 0 24 24",
                 fill: "currentColor", class: css_class, "aria-hidden": "true") do
      tag.path(d: "M5.202 2.857C7.954 4.922 10.913 9.11 12 11.358c1.087-2.247 4.046-6.436 6.798-8.501C20.783 1.366 24 .213 24 3.883c0 .732-.42 6.156-.667 7.037c-.856 3.061-3.978 3.842-6.755 3.37c4.854.826 6.089 3.562 3.422 6.299c-5.065 5.196-7.28-1.304-7.847-2.97c-.104-.305-.152-.448-.153-.327c0-.121-.05.022-.153.327c-.568 1.666-2.782 8.166-7.847 2.97c-2.667-2.737-1.432-5.473 3.422-6.3c-2.777.473-5.899-.308-6.755-3.369C.42 10.04 0 4.615 0 3.883c0-3.67 3.217-2.517 5.202-1.026")
    end
  end

  # Build grouped <option> HTML for the location selector.
  # Multi-council counties (Dublin, Cork, Galway) appear as optgroups with
  # individual councils; all other counties appear in a flat optgroup.
  def grouped_location_options(selected_county: nil, selected_council_id: nil)
    councils_by_county = Council.order(:name).group_by(&:county)
    counties_ordered = ApplicationController::COUNTIES_ORDERED
    multi_council_counties = councils_by_county.select { |_, cs| cs.size > 1 }.keys

    html = "".html_safe

    counties_ordered.select { |c| multi_council_counties.include?(c) }.each do |county|
      councils = councils_by_county[county]
      html += content_tag(:optgroup, label: county) do
        safe_join(councils.map do |council|
          is_selected = selected_council_id.present? && council.id.to_s == selected_council_id.to_s
          content_tag(:option, council.name,
            value: "council:#{council.id}",
            selected: is_selected,
            data: { county: county, council_id: council.id })
        end)
      end
    end

    single_counties = counties_ordered.reject { |c| multi_council_counties.include?(c) }
    html += content_tag(:optgroup, label: "All other counties") do
      safe_join(single_counties.map do |county|
        county_council_ids = (councils_by_county[county] || []).map { |c| c.id.to_s }
        council_match = selected_council_id.present? && county_council_ids.include?(selected_council_id.to_s)
        is_selected = (selected_county == county && selected_council_id.blank?) || council_match
        content_tag(:option, county,
          value: "county:#{county}",
          selected: is_selected,
          data: { county: county, council_id: "" })
      end)
    end

    html
  end

  def email_draft_text(template, agency:, eircode:, council_name:)
    return "" if template.blank?

    draft = template.dup
    if council_name.present? && !draft.include?("[COUNCIL]")
      draft = draft.sub(/^([ \t]*Eircode:)/, "  Council:    [COUNCIL]\n\\1")
      draft = draft.sub(/^([ \t]*Location:)/, "  Council:    [COUNCIL]\n\\1") unless draft.include?("[COUNCIL]")
    end

    draft
      .gsub("[AGENCY]", agency&.name.presence || "[AGENCY]")
      .gsub("[EIRCODE]", eircode.presence || council_name.presence || "[EIRCODE]")
      .gsub("[COUNCIL]", council_name.presence || "[COUNCIL]")
  end

  def email_draft_parts(text)
    lines = text.to_s.lines
    subject = lines.first.to_s.sub(/\ASubject:\s*/i, "").strip
    body = lines.drop(1).join.strip
    [subject, body]
  end

  def prefilled_email_link(agency, text)
    return nil if agency.email.blank?

    subject, body = email_draft_parts(text)
    "mailto:#{agency.email}?subject=#{URI.encode_www_form_component(subject)}&body=#{URI.encode_www_form_component(body)}"
  end
end
