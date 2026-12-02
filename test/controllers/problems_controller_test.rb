require "test_helper"

class ProblemsControllerTest < ActionDispatch::IntegrationTest
  test "homepage loads successfully" do
    get root_path
    assert_response :success
    assert_select "h1", text: /What needs fixing/i
  end

  test "homepage offers a browse option" do
    get root_path

    assert_response :success
    assert_select "a[href=?]", browse_path, text: /Browse by Eircode or county/
  end

  test "header shows the temporary logo tagline" do
    get root_path

    assert_response :success
    assert_select "span", text: /Finding the right agency, usually\./
  end

  test "header links to issue trends" do
    get root_path

    assert_response :success
    assert_select "a[href=?]", stats_path, text: /Issue Trends/
    assert_select "a[href=?] span", stats_path, text: "Trends"
  end

  test "header hides admin login from visitors" do
    get root_path

    assert_response :success
    assert_select "a[href=?]", admin_login_path, count: 0
  end

  test "browse page shows eircode input before categories" do
    get browse_path
    assert_response :success
    assert_select "input[name=eircode]"
    assert_select "a", text: /Pothole/, count: 0
  end

  test "entering eircode reveals category list" do
    get browse_path, params: { eircode: "D01 X2Y3" }
    assert_response :success
    assert_select "p", text: /Select a problem category/
    assert_select "a", text: /Pothole/
  end

  test "homepage category badges include local and national agency counts" do
    national = Agency.create!(name: "National Roads Agency", description: "National roads", phone: "1800 000 000", national: true)
    national.problem_categories << problem_categories(:potholes)

    get browse_path, params: { eircode: "D01 X2Y3" }

    assert_response :success
    assert_select "span", text: /2 agencies/
  end

  test "electricity and water categories appear first" do
    ProblemCategory.create!(name: "Water Supply Issues", description: "Water supply issues")

    get browse_path, params: { eircode: "D01 X2Y3" }
    assert_response :success
    headings = css_select("h3").map { |element| element.text.strip }
    assert_equal ["Electricity Outage/Fault", "Water Supply Issues"], headings.first(2)
  end

  test "valid eircode shows matched council confirmation" do
    get browse_path, params: { eircode: "D01 X2Y3" }
    assert_response :success
    assert_select "p", text: /Dublin/
  end

  test "unknown eircode still shows categories with warning" do
    get browse_path, params: { eircode: "ZZZ 9999" }
    assert_response :success
    assert_select "p", text: /Couldn't match/
    assert_select "a", text: /Pothole/
  end

  test "selecting a category with valid eircode shows local agencies" do
    category = problem_categories(:potholes)
    get problem_path(category), params: { eircode: "D01 X2Y3" }
    assert_response :success
    assert_select "h2", text: /Dublin City Council Roads/
  end

  test "selecting a category with no agencies shows message" do
    empty_category = ProblemCategory.create!(name: "Empty Category", description: "No agencies yet")
    get problem_path(empty_category), params: { eircode: "D01 X2Y3" }
    assert_response :success
    assert_select "p", text: /No agencies found/
  end

  test "agency with a Bluesky link shows a Bluesky action" do
    agency = agencies(:dublin_roads)

    get problem_path(problem_categories(:potholes)), params: { eircode: "D01 X2Y3" }

    assert_response :success
    assert_select "a[href=?]", agency.bluesky_url, text: "Bluesky"
  end

  test "contact details include copy controls and safe external links" do
    category = problem_categories(:potholes)
    category.update!(email_template: "Hello {{council_name}}")
    agency = agencies(:dublin_roads)

    get problem_path(category), params: { eircode: "D01 X2Y3" }

    assert_response :success
    assert_select "div[data-copy-to-clipboard-text-value]" do |controllers|
      values = controllers.map { |element| element["data-copy-to-clipboard-text-value"] }
      assert_includes values, agency.phone
      assert_includes values, agency.email
      assert_includes values, agency.website
    end
    assert_select "button[data-action]", minimum: 3
    assert_select "span[aria-live='polite']", minimum: 3
    assert_select "a[target='_blank']" do |links|
      links.each { |link| assert_equal "noopener noreferrer", link["rel"] }
    end
    assert_select "a", text: /Open prefilled email/
  end

  test "category with an emergency phone shows a call first panel" do
    category = ProblemCategory.create!(
      name: "Emergency Category",
      description: "Test emergency guidance",
      emergency_phone: "1800 123 456",
      emergency_guidance: "Call this emergency line first"
    )

    get problem_path(category), params: { eircode: "D01 X2Y3" }

    assert_response :success
    assert_select "h2", text: "Call this first"
    assert_select "svg.text-red-600", minimum: 1
    assert_select "a[href='tel:1800 123 456']", text: /1800 123 456/
    assert_select "a[href='tel:112']", text: "999/112"
  end

  test "category without an emergency phone shows the safety fallback" do
    category = ProblemCategory.create!(
      name: "Guidance Only Category",
      description: "Test safety guidance",
      emergency_guidance: "If there is immediate danger, call the emergency services."
    )

    get problem_path(category), params: { eircode: "D01 X2Y3" }

    assert_response :success
    assert_select "h2", text: "Safety first"
    assert_select "svg.text-red-600", minimum: 1
    assert_select "p", text: /Otherwise, use the contacts below/
    assert_select "a[href='tel:112']", text: "999/112"
  end

  test "category without emergency guidance does not show a triage panel" do
    get problem_path(problem_categories(:potholes)), params: { eircode: "D01 X2Y3" }

    assert_response :success
    assert_select "h2", text: /Call this first/, count: 0
    assert_select "h2", text: /Safety first/, count: 0
  end

  test "only national agencies are shown when no local agencies exist for the council" do
    category = problem_categories(:potholes)
    national = Agency.create!(
      name: "National Pothole Agency",
      description: "Handles potholes nationally",
      phone: "1800 000 000",
      national: true
    )
    category.agencies << national

    get problem_path(category), params: { eircode: "T12 X2Y3" }

    assert_response :success
    assert_select "p", text: /No local agencies found/
    assert_select "h2", text: /National Pothole Agency/
    assert_select "h2", text: /Dublin City Council Roads/, count: 0
  end

  test "no agencies are shown when neither local nor national agencies exist for the council" do
    category = problem_categories(:potholes)

    get problem_path(category), params: { eircode: "T12 X2Y3" }

    assert_response :success
    assert_select "h2", text: /Dublin City Council Roads/, count: 0
    assert_select "p", text: /No agencies found/
  end

  test "counties with multiple councils show a council select" do
    city = Council.create!(name: "Galway City Council", county: "Galway", website: "https://www.galwaycity.ie")
    county = Council.create!(name: "Galway County Council", county: "Galway", website: "https://www.galway.ie")

    get browse_path, params: { eircode: "H91 X2Y3" }

    assert_response :success
    assert_select "select[name=council_id][data-location-picker-target=council][data-controller=council-selector][data-action='change->council-selector#submit']"
    assert_select "select[name=council_id] option", text: city.name
    assert_select "select[name=council_id] option", text: county.name
    assert_select "p", text: /More than one council covers Galway/
    assert_select "p", text: /Select a problem category/, count: 0
    assert_select "a", text: /Pothole/, count: 0
  end

  test "counties with a single council do not show a council select" do
    get browse_path, params: { eircode: "D01 X2Y3" }

    assert_response :success
    assert_select "select[name=council_id]", count: 0
    assert_select "p", text: /Showing results for Dublin City Council/
  end

  test "location picker can submit a detected council directly" do
    get browse_path

    assert_response :success
    assert_select "form[data-controller=location-picker][data-location-picker-boundaries-url-value='#{councils_geojson_path}']"
    assert_select "input[type=hidden][name=county][data-location-picker-target=county]"
    assert_select "input[type=hidden][name=council_id][data-location-picker-target=council]"
  end

  test "selected council limits local agencies on results page" do
    category = problem_categories(:potholes)
    city = Council.create!(name: "Galway City Council", county: "Galway", website: "https://www.galwaycity.ie")
    county = Council.create!(name: "Galway County Council", county: "Galway", website: "https://www.galway.ie")
    city_agency = Agency.create!(name: "Galway City Roads", description: "City roads", phone: "091 536400", council: city)
    county_agency = Agency.create!(name: "Galway County Roads", description: "County roads", phone: "091 509000", council: county)
    category.agencies << [city_agency, county_agency]

    get problem_path(category), params: { eircode: "H91 X2Y3", council_id: county.id }

    assert_response :success
    assert_select "h2", text: /Galway County Roads/
    assert_select "h2", text: /Galway City Roads/, count: 0
    assert_select "p", text: /Galway County Council/
  end

  test "council id from another county sends users back to the council picker" do
    Council.create!(name: "Galway City Council", county: "Galway", website: "https://www.galwaycity.ie")
    Council.create!(name: "Galway County Council", county: "Galway", website: "https://www.galway.ie")

    get problem_path(problem_categories(:potholes)), params: { eircode: "H91 X2Y3", council_id: councils(:dublin_city).id }

    assert_redirected_to browse_path(eircode: "H91 X2Y3", county: "Galway")
  end

  test "eircode matching multiple councils reveals categories once a council is chosen" do
    Council.create!(name: "Galway City Council", county: "Galway", website: "https://www.galwaycity.ie")
    county = Council.create!(name: "Galway County Council", county: "Galway", website: "https://www.galway.ie")

    get browse_path, params: { eircode: "H91 X2Y3", council_id: county.id }

    assert_response :success
    assert_select "p", text: /Select a problem category/
    assert_select "a", text: /Pothole/
    assert_select "p", text: /Showing results for #{Regexp.escape(county.name)}/
  end

  test "eircode category link without a council redirects back to the council picker" do
    Council.create!(name: "Galway City Council", county: "Galway", website: "https://www.galwaycity.ie")
    Council.create!(name: "Galway County Council", county: "Galway", website: "https://www.galway.ie")

    get problem_path(problem_categories(:potholes)), params: { eircode: "H91 X2Y3" }

    assert_redirected_to browse_path(eircode: "H91 X2Y3", county: "Galway")
  end

  test "selected council is preserved in category and back links" do
    county = Council.create!(name: "Galway County Council", county: "Galway", website: "https://www.galway.ie")

    get browse_path, params: { eircode: "H91 X2Y3", council_id: county.id }
    assert_response :success
    assert_select "a[href*='council_id=#{county.id}']"

    get problem_path(problem_categories(:potholes)), params: { eircode: "H91 X2Y3", council_id: county.id }
    assert_response :success
    assert_select "a[href*='council_id=#{county.id}']"
  end

  test "selecting a council still records county based lookup stats" do
    category = problem_categories(:potholes)
    council = Council.create!(name: "Galway County Council", county: "Galway", website: "https://www.galway.ie")

    assert_difference -> { Lookup.where(county: "Galway").count }, 1 do
      get problem_path(category), params: { eircode: "H91 X2Y3", council_id: council.id }
    end
  end

  test "county browse link is available without an eircode" do
    get browse_path
    assert_response :success
    assert_select "a[href*='browse=county']", text: /No Eircode\? Browse by county/
  end

  test "choosing a county reveals categories without an eircode" do
    get browse_path, params: { browse: "county", county: "Dublin" }
    assert_response :success
    assert_select "input[name=eircode]", count: 0
    assert_select "p", text: /Select a problem category/
    assert_select "a", text: /Pothole/
    assert_select "select[name=county] option[selected='selected']", text: "Dublin"
  end

  test "county browse with multiple councils shows the council picker" do
    city = Council.create!(name: "Galway City Council", county: "Galway", website: "https://www.galwaycity.ie")
    county = Council.create!(name: "Galway County Council", county: "Galway", website: "https://www.galway.ie")

    get browse_path, params: { browse: "county", county: "Galway" }

    assert_response :success
    assert_select "select[name=council_id][data-location-picker-target=council][data-controller=council-selector][data-action='change->council-selector#submit']"
    assert_select "select[name=council_id] option", text: city.name
    assert_select "select[name=council_id] option", text: county.name
    assert_select "p", text: /More than one council covers Galway/
    assert_select "p", text: /choose your council area above to see the categories/
    assert_select "p", text: /Select a problem category/, count: 0
    assert_select "a", text: /Pothole/, count: 0
  end

  test "county browse reveals categories once a council is chosen" do
    Council.create!(name: "Galway City Council", county: "Galway", website: "https://www.galwaycity.ie")
    county = Council.create!(name: "Galway County Council", county: "Galway", website: "https://www.galway.ie")

    get browse_path, params: { browse: "county", county: "Galway", council_id: county.id }

    assert_response :success
    assert_select "p", text: /Select a problem category/
    assert_select "a", text: /Pothole/
    assert_select "p", text: /Showing results for #{Regexp.escape(county.name)}/
  end

  test "county browse category link without a council redirects back to the council picker" do
    Council.create!(name: "Galway City Council", county: "Galway", website: "https://www.galwaycity.ie")
    Council.create!(name: "Galway County Council", county: "Galway", website: "https://www.galway.ie")

    get problem_path(problem_categories(:potholes)), params: { browse: "county", county: "Galway" }

    assert_redirected_to browse_path(browse: "county", county: "Galway")
  end

  test "unknown county shows a warning and no categories" do
    get browse_path, params: { browse: "county", county: "Atlantis" }
    assert_response :success
    assert_select "p", text: /Couldn't match.*Atlantis/
    assert_select "a", text: /Pothole/, count: 0
  end

  test "county browse uses the selected council to filter local agencies and record stats" do
    category = problem_categories(:potholes)
    city = Council.create!(name: "Galway City Council", county: "Galway", website: "https://www.galwaycity.ie")
    county = Council.create!(name: "Galway County Council", county: "Galway", website: "https://www.galway.ie")
    city_agency = Agency.create!(name: "Galway City Roads", description: "City roads", phone: "091 536400", council: city)
    county_agency = Agency.create!(name: "Galway County Roads", description: "County roads", phone: "091 509000", council: county)
    category.agencies << [city_agency, county_agency]

    assert_difference -> { Lookup.where(county: "Galway").count }, 1 do
      get problem_path(category), params: { browse: "county", county: "Galway", council_id: county.id }
    end

    assert_response :success
    assert_select "h2", text: /Galway County Roads/
    assert_select "h2", text: /Galway City Roads/, count: 0
  end

  test "county browse is preserved in category and back links" do
    Council.create!(name: "Galway City Council", county: "Galway", website: "https://www.galwaycity.ie")
    county = Council.create!(name: "Galway County Council", county: "Galway", website: "https://www.galway.ie")

    get browse_path, params: { browse: "county", county: "Galway", council_id: county.id }
    assert_response :success
    assert_select "a[href*='browse=county']"
    assert_select "a[href*='county=Galway']"
    assert_select "a[href*='council_id=#{county.id}']"

    get problem_path(problem_categories(:potholes)), params: { browse: "county", county: "Galway", council_id: county.id }
    assert_response :success
    assert_select "a[href*='browse=county']"
    assert_select "a[href*='county=Galway']"
    assert_select "a[href*='council_id=#{county.id}']"
  end

  test "shared eircode council selector is clearly labelled" do
    Council.create!(name: "Galway City Council", county: "Galway", website: "https://www.galwaycity.ie")
    Council.create!(name: "Galway County Council", county: "Galway", website: "https://www.galway.ie")

    get browse_path, params: { eircode: "H91 X2Y3" }

    assert_response :success
    assert_select "label", text: /Choose your council for exact results/
  end

  test "stale contacts are flagged with their official source" do
    agency = agencies(:dublin_roads)
    agency.update!(last_verified_at: 7.months.ago, source_url: "https://www.dublincity.ie/contact")

    get problem_path(problem_categories(:potholes)), params: { eircode: "D01 X2Y3" }

    assert_response :success
    assert_select "span", text: /needs checking/
    assert_select "a[href='https://www.dublincity.ie/contact']", text: /Check official source/
  end

  test "each agency gets its own prefilled email draft" do
    category = problem_categories(:potholes)
    category.update!(email_template: "Subject: Test Report - [EIRCODE]\n\nDear [AGENCY],\n\nCouncil: [COUNCIL]\nEircode: [EIRCODE]\n")
    second = Agency.create!(
      name: "Dublin Roads Partnership",
      description: "Additional roads contact",
      phone: "01 333 3333",
      email: "second@example.ie",
      council: councils(:dublin_city)
    )
    category.agencies << second

    get problem_path(category), params: { eircode: "D01 X2Y3" }

    assert_response :success
    assert_select "button[data-email-draft-target=button]", minimum: 2
    assert_select "button#copy-btn[data-action='click->email-draft#copy']"
    assert_select "script", text: /copyTemplate/, count: 0
    assert_select "button", text: agencies(:dublin_roads).name
    assert_select "button", text: second.name
    assert_select "textarea[data-email-draft-target=draft]", minimum: 2
    assert_select "textarea", text: /Dear #{Regexp.escape(agencies(:dublin_roads).name)}/
    assert_select "textarea", text: /Dear #{Regexp.escape(second.name)}/
    assert_select "textarea", text: /Council:\s+Dublin City Council/
    assert_select "textarea", text: /Eircode: D01 X2Y3/
    assert_select "a[href^='mailto:second@example.ie?']", text: /Open prefilled email/
  end

  test "county browse prefills the council when no eircode is supplied" do
    category = problem_categories(:potholes)
    category.update!(email_template: "Subject: Test Report - [EIRCODE]\n\nDear [AGENCY],\n\nEircode: [EIRCODE]\n")

    get problem_path(category), params: { browse: "county", county: "Dublin" }

    assert_response :success
    assert_select "p", text: /Council details are filled in/
    assert_select "textarea", text: /Council:\s+Dublin City Council/
    assert_select "textarea", text: /Eircode: Dublin City Council/
  end

  test "homepage has seo and social meta tags" do
    get root_path

    assert_response :success
    assert_select "title", text: /WhoFixesThis\.ie — Find who fixes local issues in Ireland/
    assert_select "meta[name='description'][content*=?]", "WhoFixesThis.ie helps you find the right Irish council"
    assert_select "meta[property='og:title'][content*=?]", "WhoFixesThis.ie — Find who fixes local issues"
    assert_select "meta[property='og:description'][content*=?]", "right Irish council"
    assert_select "meta[property='og:image'][content*=?]", "social-preview.png"
    assert_select "meta[property='og:site_name'][content=?]", "WhoFixesThis.ie"
    assert_select "meta[name='twitter:card'][content=?]", "summary_large_image"
    assert_select "meta[name='twitter:title'][content*=?]", "WhoFixesThis.ie — Find who fixes local issues"
    assert_select "meta[name='twitter:description'][content*=?]", "right Irish council"
    assert_select "meta[name='twitter:image'][content*=?]", "social-preview.png"
  end

  test "header links to browse" do
    get root_path

    assert_response :success
    assert_select "a[href=?]", browse_path, text: /Browse by location/
    assert_select "a[href=?] span", browse_path, text: "Browse"
  end

  test "browse page links back to the guided flow" do
    get browse_path

    assert_response :success
    assert_select "a[href=?]", root_path, text: /Use guided finder instead/
    assert_select "a[href=?]", browse_path, text: /Browse by location/, count: 0
    assert_select "a[href=?]", root_path, text: /Guided finder/
    assert_select "a[href=?] span", root_path, text: "Guided"
  end

  test "find path redirects to homepage" do
    category = problem_categories(:potholes)

    get find_path(category_id: category.id)

    assert_redirected_to root_path(category_id: category.id)
  end

  test "guided flow starts with the what step" do
    get root_path

    assert_response :success
    assert_select "title", text: /WhoFixesThis\.ie — Find who fixes local issues in Ireland/
    assert_select "h1", text: /What needs fixing/
    assert_select "ol.justify-center[aria-label=?]", "Progress"
    assert_select "a", text: /Pothole/
    assert_select "a", text: /Drainage/
    assert_select "details", count: 0
    assert_select "input[name=eircode]", count: 0
  end

  test "guided flow asks for location after a category is chosen" do
    category = problem_categories(:potholes)

    get root_path, params: { category_id: category.id }

    assert_response :success
    assert_select "h1", text: /Where is it/
    assert_select "input[name=eircode]"
    assert_select "form[action=?]", problem_path(category)
    assert_select "input[name=flow][value=guided]"
    assert_select "a[href=?]", root_path, text: /Change issue type/
  end

  test "guided flow skips location for national-only categories" do
    category = problem_categories(:electricity)

    get root_path, params: { category_id: category.id }

    assert_redirected_to problem_path(category, flow: "guided")
  end

  test "guided flow preserves a known county for national-only categories" do
    category = problem_categories(:electricity)

    get root_path, params: { category_id: category.id, county: "Dublin" }

    assert_redirected_to problem_path(category, county: "Dublin", browse: "county", flow: "guided")
  end

  test "national-only results log a known county without showing it" do
    category = problem_categories(:electricity)

    assert_difference "Lookup.count", 1 do
      get problem_path(category), params: { county: "Dublin", flow: "guided" }
    end

    assert_response :success
    assert_equal "Dublin", Lookup.last.county
    assert_select "p", text: "Handled nationally - no Eircode needed"
    assert_select "a[href=?]", root_path do |link|
      assert_no_match(/\(Dublin\)/, link.text)
    end
  end

  test "national-only results log the county from a known eircode" do
    category = problem_categories(:electricity)

    assert_difference "Lookup.count", 1 do
      get problem_path(category), params: { eircode: "D01 X2Y3", flow: "guided" }
    end

    assert_equal "Dublin", Lookup.last.county
  end

  test "national-only results need no location and log a national lookup" do
    category = problem_categories(:electricity)

    assert_difference "Lookup.count", 1 do
      get problem_path(category), params: { flow: "guided" }
    end

    assert_response :success
    assert_select "h1", text: /Electricity Outage\/Fault/
    assert_select "p", text: "Handled nationally - no Eircode needed"
    assert_select "input[name=eircode]", count: 0
    assert_select "a[href=?]", root_path, text: /Change issue type/
    assert_select "ol[aria-label=\"Progress\"]" do
      assert_select "li", text: /What/, count: 1
      assert_select "li", text: /Where/, count: 1
      assert_select "li", text: /Who to contact/, count: 1
      assert_select "svg.text-irish", minimum: 2
    end
    assert_equal Lookup::NATIONAL_COUNTY, Lookup.last.county
  end

  test "guided results page links back to the guided location step" do
    category = problem_categories(:potholes)

    get problem_path(category), params: { eircode: "D01 X2Y3", flow: "guided" }

    assert_response :success
    assert_select "a[href*='category_id=#{category.id}']", text: /Change location/
    assert_select "a[href*='flow=guided']"
    assert_select "ol.justify-center[aria-label=?]", "Progress"
    assert_select "svg.text-irish", minimum: 1
  end

  test "guided county back step keeps a visible way to continue" do
    category = problem_categories(:potholes)
    council = Council.create!(name: "Kildare County Council", county: "Kildare", website: "https://www.kildare.ie")

    get root_path, params: { category_id: category.id, browse: "county", county: "Kildare", council_id: council.id, flow: "guided" }

    assert_response :success
    assert_select "select[name=county] option[selected]", text: "Kildare"
    assert_select "input[type=submit][value='Show contacts →']"
    assert_select "noscript input[type=submit]", count: 0
    assert_select "p", text: /Location set to Kildare County Council/
    assert_select "p", text: /Showing results for/, count: 0
  end

  test "guided flow preserves the chosen category when a council is needed" do
    Council.create!(name: "Galway City Council", county: "Galway", website: "https://www.galwaycity.ie")
    Council.create!(name: "Galway County Council", county: "Galway", website: "https://www.galway.ie")
    category = problem_categories(:potholes)

    get problem_path(category), params: { eircode: "H91 X2Y3", flow: "guided" }

    assert_response :redirect
    assert_match %r{/\?}, response.location
    assert_match(/category_id=#{category.id}/, response.location)
    assert_match(/flow=guided/, response.location)
  end
end
