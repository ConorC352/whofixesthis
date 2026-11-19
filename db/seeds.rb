# Clear existing data (order matters — delete dependents first)
Lookup.destroy_all
AgencyCategoryMapping.destroy_all
Agency.destroy_all
ProblemCategory.destroy_all
Council.destroy_all

# Create Problem Categories
categories = [
  {
    name: "Electricity Outage/Fault",
    description: "Electricity outages, power cuts, and electrical network faults",
    email_template: "Subject: Electricity Fault Report — [YOUR ADDRESS], [EIRCODE]\n\nDear [AGENCY],\n\nI am writing to report an electricity fault at the following location:\n\n  Address:    [YOUR FULL ADDRESS]\n  Eircode:    [EIRCODE]\n  Date/Time:  [DATE AND TIME FAULT BEGAN]\n  Description: [e.g. Complete power outage / flickering lights / damaged cable on street]\n\nPlease log this fault and provide a reference number. If this is an emergency or involves a downed power line, I understand the emergency line is 1800 372 999.\n\nYours sincerely,\n[YOUR NAME]\n[YOUR PHONE NUMBER]\n[YOUR EMAIL]"
  },
  {
    name: "Water Supply Issues",
    description: "Water supply problems, leaks, low pressure, and water quality issues",
    email_template: "Subject: Water Supply Issue Report — [YOUR ADDRESS], [EIRCODE]\n\nDear [AGENCY],\n\nI am writing to report a water supply issue at the following location:\n\n  Address:    [YOUR FULL ADDRESS]\n  Eircode:    [EIRCODE]\n  Date seen:  [DATE]\n  Issue type: [e.g. No water supply / low pressure / discoloured water / burst main on street]\n  Description: [Further details]\n\nPlease investigate and advise on the expected resolution time. For emergencies the 24-hour line is 1800 278 278.\n\nYours sincerely,\n[YOUR NAME]\n[YOUR PHONE NUMBER]\n[YOUR EMAIL]"
  },
  {
    name: "Pothole & Road Damage",
    description: "Potholes, cracked pavements, and damaged road surfaces",
    email_template: "Subject: Road Defect Report — [STREET NAME], [EIRCODE]\n\nDear [AGENCY],\n\nI am writing to report a road defect at the following location:\n\n  Location:   [STREET NAME OR NEAREST LANDMARK]\n  Eircode:    [EIRCODE]\n  Date seen:  [DATE]\n  Description: [e.g. Pothole approx. 40cm wide, 8cm deep, in left lane near junction with X Street]\n\nThis defect poses a risk to road users and cyclists. I would be grateful if it could be inspected and repaired as soon as possible.\n\nPlease confirm receipt of this report and provide a reference number.\n\nYours sincerely,\n[YOUR NAME]\n[YOUR PHONE NUMBER]\n[YOUR EMAIL]"
  },
  {
    name: "Drainage Issues",
    description: "Problems with surface water drainage, sewerage systems, and flooding",
    email_template: "Subject: Drainage Issue Report — [STREET NAME], [EIRCODE]\n\nDear [AGENCY],\n\nI am writing to report a drainage issue at the following location:\n\n  Location:   [STREET NAME OR NEAREST LANDMARK]\n  Eircode:    [EIRCODE]\n  Date seen:  [DATE]\n  Description: [e.g. Blocked drain causing surface flooding / standing water on footpath after rainfall]\n\nThis issue is causing difficulty for pedestrians and may worsen during heavy rainfall. I would appreciate an inspection at your earliest convenience.\n\nPlease confirm receipt of this report and advise on expected response time.\n\nYours sincerely,\n[YOUR NAME]\n[YOUR PHONE NUMBER]\n[YOUR EMAIL]"
  },
  {
    name: "Street Lighting",
    description: "Faulty or missing street lights and public lighting issues",
    email_template: "Subject: Street Lighting Fault Report — [STREET NAME], [EIRCODE]\n\nDear [AGENCY],\n\nI am writing to report a public lighting fault at the following location:\n\n  Location:   [STREET NAME / POLE NUMBER IF VISIBLE]\n  Eircode:    [EIRCODE]\n  Date seen:  [DATE]\n  Fault type: [e.g. Light not working / flickering / damaged pole / light on during daytime]\n\nThis fault creates a safety concern for pedestrians, cyclists, and drivers, particularly during the winter months.\n\nPlease arrange for inspection and repair at your earliest convenience, and confirm receipt of this report.\n\nYours sincerely,\n[YOUR NAME]\n[YOUR PHONE NUMBER]\n[YOUR EMAIL]"
  },
  {
    name: "Litter & Illegal Dumping",
    description: "Street cleaning services and reporting of illegal waste disposal",
    email_template: "Subject: Illegal Dumping / Litter Report — [LOCATION], [EIRCODE]\n\nDear [AGENCY],\n\nI am writing to report an illegal dumping / litter issue at the following location:\n\n  Location:   [SPECIFIC STREET, LANE, OR AREA]\n  Eircode:    [EIRCODE]\n  Date seen:  [DATE]\n  Description: [e.g. Mattresses and black bags dumped at entrance to laneway / accumulation of litter on footpath]\n\nThis waste is unsightly and poses a potential health and environmental hazard. I request that it be cleared and, where possible, the responsible party identified.\n\nPlease confirm receipt and advise on expected clearance.\n\nYours sincerely,\n[YOUR NAME]\n[YOUR PHONE NUMBER]\n[YOUR EMAIL]"
  },
  {
    name: "Graffiti & Vandalism",
    description: "Removal of graffiti and repair of vandalized public property",
    email_template: "Subject: Graffiti / Vandalism Report — [LOCATION], [EIRCODE]\n\nDear [AGENCY],\n\nI am writing to report graffiti / vandalism at the following location:\n\n  Location:   [SPECIFIC WALL, BRIDGE, OR STRUCTURE]\n  Eircode:    [EIRCODE]\n  Date seen:  [DATE]\n  Description: [e.g. Graffiti on railway bridge wall, approximately 3 metres wide / damaged bus shelter]\n\nI would be grateful if this could be removed / repaired in a timely manner to maintain the appearance of the area.\n\nPlease confirm receipt of this report.\n\nYours sincerely,\n[YOUR NAME]\n[YOUR PHONE NUMBER]\n[YOUR EMAIL]"
  },
  {
    name: "Parking & Traffic",
    description: "Parking violations, traffic congestion, and traffic management issues",
    email_template: "Subject: Parking / Traffic Issue Report — [LOCATION], [EIRCODE]\n\nDear [AGENCY],\n\nI am writing to report a persistent parking or traffic management issue at the following location:\n\n  Location:   [STREET NAME / JUNCTION]\n  Eircode:    [EIRCODE]\n  Date seen:  [DATE — or \"ongoing\"]\n  Issue type: [e.g. Vehicles regularly blocking yellow lines / dangerous parking at school / junction visibility issue]\n  Description: [Further details]\n\nThis issue is creating a safety risk / traffic obstruction and I would appreciate enforcement action or traffic management review.\n\nPlease confirm receipt of this report.\n\nYours sincerely,\n[YOUR NAME]\n[YOUR PHONE NUMBER]\n[YOUR EMAIL]"
  }
]

problem_categories = categories.map { |cat| ProblemCategory.create!(cat) }

# Convenience references using actual created IDs
electricity, water_supply, potholes, drainage, lighting, litter, graffiti, parking = problem_categories.map(&:id)

# Create Irish Councils
councils = [
  { name: "Dublin City Council",                   county: "Dublin",   website: "https://www.dublincity.ie" },
  { name: "Cork City Council",                     county: "Cork",     website: "https://www.corkcity.ie" },
  { name: "Galway City Council",                   county: "Galway",   website: "https://www.galwaycity.ie" },
  { name: "Limerick City & County Council",        county: "Limerick", website: "https://www.limerick.ie" },
  { name: "Waterford City & County Council",       county: "Waterford",website: "https://www.waterfordcouncil.ie" },
  { name: "Dun Laoghaire-Rathdown County Council", county: "Dublin",   website: "https://www.dlrcoco.ie" },
  { name: "Fingal County Council",                 county: "Dublin",   website: "https://www.fingal.ie" },
  { name: "South Dublin County Council",           county: "Dublin",   website: "https://www.sdcc.ie" },
  { name: "Wicklow County Council",                county: "Wicklow",  website: "https://www.wicklowcoco.ie" },
  { name: "Kildare County Council",                county: "Kildare",  website: "https://www.kildarecoco.ie" },
  { name: "Wexford County Council",                county: "Wexford",  website: "https://www.wexfordcoco.ie" },
  { name: "Laois County Council",                  county: "Laois",    website: "https://www.laois.ie" }
]

cc = councils.map { |c| Council.create!(c) }
dublin_city, cork_city, galway_city, limerick, waterford,
dlr, fingal, south_dublin, wicklow, kildare, wexford, laois = cc

agencies_data = [
  # ── Dublin City ──────────────────────────────────────────────────────────
  {
    name: "Dublin City Council – Roads & Traffic",
    description: "Road maintenance, traffic management, and pothole repairs in Dublin City",
    phone: "+353 1 222 2222", email: "roads@dublincity.ie",
    website: "https://citizenhub.dublincity.ie/MyServices",
    council: dublin_city, categories: [drainage, potholes]
  },
  {
    name: "Dublin City Council – Environment & Street Cleaning",
    description: "Street cleaning, litter removal, and graffiti removal in Dublin City",
    phone: "+353 1 222 3333", email: "environment@dublincity.ie",
    website: "https://citizenhub.dublincity.ie/MyServices",
    council: dublin_city, categories: [graffiti, litter]
  },
  {
    name: "Dublin City Council – Public Lighting",
    description: "Street lighting maintenance and public lighting issues in Dublin City",
    phone: "+353 1 222 2222", email: "lighting@dublincity.ie",
    website: "https://citizenhub.dublincity.ie/MyServices",
    council: dublin_city, categories: [lighting]
  },
  {
    name: "Dublin City Council – Parking & Traffic",
    description: "Parking enforcement, traffic management, and congestion issues in Dublin City",
    phone: "+353 1 602 2000", email: "parking@dublincity.ie",
    website: "https://citizenhub.dublincity.ie/MyServices",
    council: dublin_city, categories: [parking]
  },

  # ── Cork City ─────────────────────────────────────────────────────────────
  {
    name: "Cork City Council – Roads & Environment",
    description: "Road maintenance, drainage, and environmental services for Cork City",
    phone: "+353 21 496 1000", email: "customerservices@corkcity.ie",
    website: "https://corkcity.submit.com/show/382",
    council: cork_city, categories: [drainage, potholes, graffiti, litter, lighting, parking]
  },

  # ── Galway City ───────────────────────────────────────────────────────────
  {
    name: "Galway City Council – Roads & Environment",
    description: "Road maintenance, drainage, and public services for Galway City",
    phone: "+353 91 536 400", email: "roads@galwaycity.ie",
    website: "https://www.galwaycity.ie/services/roads-and-transport/roads-and-transport-services/road-maintenance",
    council: galway_city, categories: [drainage, potholes, graffiti, litter, lighting, parking]
  },

  # ── Limerick ──────────────────────────────────────────────────────────────
  {
    name: "Limerick City & County Council – Roads & Environment",
    description: "Roads, drainage, and environmental services for Limerick",
    phone: "+353 61 556 000", email: "customerservices@limerick.ie",
    website: "https://www.limerick.ie/council/services/roads-and-travel/road-maintenance/public-roads-maintenance",
    council: limerick, categories: [drainage, potholes, graffiti, litter, lighting, parking]
  },

  # ── Waterford ─────────────────────────────────────────────────────────────
  {
    name: "Waterford City & County Council – Roads & Environment",
    description: "Roads, drainage, and environmental services for Waterford",
    phone: "+353 51 309 300", email: "info@waterfordcouncil.ie",
    website: "https://waterfordcouncil.ie/services/roads-transport/road-maintenance/",
    council: waterford, categories: [drainage, potholes, graffiti, litter, lighting, parking]
  },

  # ── South Dublin ──────────────────────────────────────────────────────────
  {
    name: "South Dublin County Council – Roads & Environment",
    description: "Roads, drainage, and environmental services for South Dublin County",
    phone: "+353 1 414 9000", email: "info@sdcc.ie",
    website: "https://customercare.southdublin.ie/",
    council: south_dublin, categories: [drainage, potholes, graffiti, litter, lighting, parking]
  },

  # ── Fingal ────────────────────────────────────────────────────────────────
  {
    name: "Fingal County Council – Roads & Environment",
    description: "Roads, drainage, and environmental services for Fingal (North County Dublin)",
    phone: "+353 1 890 5000", email: "info@fingal.ie",
    website: "https://survey123.arcgis.com/share/106e9c9c62094a79a9a21599dfacd920",
    council: fingal, categories: [drainage, potholes, graffiti, litter, lighting, parking]
  },

  # ── National agencies ─────────────────────────────────────────────────────
  {
    name: "ESB Networks",
    description: "Responsible for electricity distribution, fault repair, and planned outages across Ireland. Available 24/7 for emergencies.",
    phone: "1800 372 999",
    website: "https://www.esbnetworks.ie/services/power-outages/report-a-fault",
    twitter_url: "https://x.com/ESBNetworks",
    national: true, categories: [electricity]
  },
  {
    name: "Uisce Éireann (Irish Water)",
    description: "National water and wastewater service provider for Ireland. Report leaks, low pressure, water quality issues, and burst mains.",
    phone: "1800 278 278",
    website: "https://www.water.ie/contact/leak-on-public-property",
    twitter_url: "https://x.com/IrishWater",
    national: true, categories: [water_supply, drainage]
  },
]

agencies_data.each do |data|
  cats = data.delete(:categories)
  agency = Agency.create!(data)
  cats.each { |cat_id| AgencyCategoryMapping.create!(agency: agency, problem_category_id: cat_id) }
end

puts "✓ Created #{ProblemCategory.count} problem categories"
puts "✓ Created #{Council.count} Irish councils"
puts "✓ Created #{Agency.count} agencies"
puts "✓ Created #{AgencyCategoryMapping.count} category mappings"

# ── Seed anonymous lookup data (6 months of plausible historical data) ──────
puts "Seeding lookup trends data..."

# Reload category IDs after creation
cats = ProblemCategory.all.index_by(&:name)
drainage  = cats["Drainage Issues"]&.id
potholes  = cats["Pothole & Road Damage"]&.id
graffiti  = cats["Graffiti & Vandalism"]&.id
litter    = cats["Litter & Illegal Dumping"]&.id
lighting  = cats["Street Lighting"]&.id
parking   = cats["Parking & Traffic"]&.id

# County → [category_id, weight] — higher weight = more likely
# Weights roughly reflect population density and known Irish civic issues
COUNTY_DISTRIBUTIONS = {
  "Dublin"     => { potholes => 30, lighting => 25, litter => 20, drainage => 15, graffiti => 7, parking => 3 },
  "Cork"       => { potholes => 28, drainage => 22, litter => 18, lighting => 20, graffiti => 8, parking => 4 },
  "Galway"     => { drainage => 30, potholes => 28, litter => 15, lighting => 18, graffiti => 6, parking => 3 },
  "Limerick"   => { potholes => 25, litter => 22, lighting => 20, drainage => 20, graffiti => 8, parking => 5 },
  "Waterford"  => { potholes => 30, drainage => 25, litter => 20, lighting => 18, graffiti => 5, parking => 2 },
  "Kildare"    => { potholes => 32, lighting => 20, drainage => 20, litter => 18, graffiti => 6, parking => 4 },
  "Meath"      => { potholes => 35, drainage => 25, litter => 15, lighting => 15, graffiti => 5, parking => 5 },
  "Wicklow"    => { drainage => 30, potholes => 30, litter => 15, lighting => 15, graffiti => 7, parking => 3 },
  "Wexford"    => { drainage => 30, potholes => 28, litter => 18, lighting => 15, graffiti => 6, parking => 3 },
  "Tipperary"  => { potholes => 35, drainage => 28, litter => 15, lighting => 14, graffiti => 5, parking => 3 },
  "Donegal"    => { drainage => 35, potholes => 30, litter => 15, lighting => 12, graffiti => 5, parking => 3 },
  "Mayo"       => { drainage => 38, potholes => 28, litter => 14, lighting => 12, graffiti => 5, parking => 3 },
  "Kerry"      => { drainage => 32, potholes => 28, litter => 18, lighting => 14, graffiti => 5, parking => 3 },
  "Clare"      => { drainage => 32, potholes => 30, litter => 16, lighting => 14, graffiti => 5, parking => 3 },
  "Louth"      => { potholes => 28, lighting => 22, litter => 20, drainage => 18, graffiti => 8, parking => 4 },
  "Kilkenny"   => { potholes => 30, drainage => 28, litter => 18, lighting => 16, graffiti => 5, parking => 3 },
  "Laois"      => { potholes => 32, drainage => 30, litter => 16, lighting => 14, graffiti => 5, parking => 3 },
  "Offaly"     => { potholes => 32, drainage => 30, litter => 16, lighting => 14, graffiti => 5, parking => 3 },
  "Westmeath"  => { potholes => 30, drainage => 28, litter => 18, lighting => 16, graffiti => 5, parking => 3 },
  "Roscommon"  => { drainage => 35, potholes => 30, litter => 14, lighting => 13, graffiti => 5, parking => 3 },
  "Monaghan"   => { potholes => 32, drainage => 30, litter => 16, lighting => 14, graffiti => 5, parking => 3 },
  "Cavan"      => { drainage => 33, potholes => 30, litter => 16, lighting => 13, graffiti => 5, parking => 3 },
  "Sligo"      => { drainage => 32, potholes => 28, litter => 18, lighting => 14, graffiti => 5, parking => 3 },
  "Leitrim"    => { drainage => 38, potholes => 28, litter => 14, lighting => 12, graffiti => 5, parking => 3 },
  "Longford"   => { potholes => 32, drainage => 30, litter => 16, lighting => 14, graffiti => 5, parking => 3 },
  "Carlow"     => { potholes => 32, drainage => 28, litter => 18, lighting => 14, graffiti => 5, parking => 3 },
}.freeze

# Volume per county (roughly proportional to population)
COUNTY_VOLUMES = {
  "Dublin" => 1800, "Cork" => 950, "Galway" => 580, "Limerick" => 480,
  "Waterford" => 320, "Kildare" => 420, "Meath" => 380, "Wicklow" => 310,
  "Wexford" => 280, "Tipperary" => 260, "Donegal" => 250, "Mayo" => 240,
  "Kerry" => 230, "Clare" => 210, "Louth" => 200, "Kilkenny" => 190,
  "Laois" => 160, "Offaly" => 155, "Westmeath" => 170, "Roscommon" => 140,
  "Monaghan" => 130, "Cavan" => 140, "Sligo" => 145, "Leitrim" => 100,
  "Longford" => 110, "Carlow" => 140,
}.freeze

lookups_to_insert = []
six_months_ago = 180.days.ago

COUNTY_DISTRIBUTIONS.each do |county, weights|
  volume = COUNTY_VOLUMES[county] || 150
  total_weight = weights.values.sum.to_f

  volume.times do
    # Weighted random category selection
    r = rand * total_weight
    cumulative = 0
    chosen_id = weights.keys.last
    weights.each do |cat_id, w|
      cumulative += w
      if r <= cumulative
        chosen_id = cat_id
        break
      end
    end

    next unless chosen_id

    # Random timestamp in last 6 months, more recent = more likely
    days_ago = (rand ** 0.7 * 180).to_i
    timestamp = six_months_ago + (180 - days_ago).days + rand(86400).seconds

    lookups_to_insert << {
      county: county,
      problem_category_id: chosen_id,
      created_at: timestamp,
      updated_at: timestamp
    }
  end
end

Lookup.insert_all(lookups_to_insert)

puts "✓ Seeded #{Lookup.count} anonymous lookup records across #{Lookup.distinct.count(:county)} counties"

