# Clear existing data (order matters — delete dependents first)
AgencyCategoryMapping.destroy_all
Agency.destroy_all
ProblemCategory.destroy_all
Council.destroy_all

# Create Problem Categories
categories = [
  { name: "Drainage Issues",         description: "Problems with surface water drainage, sewerage systems, and flooding" },
  { name: "Pothole & Road Damage",   description: "Potholes, cracked pavements, and damaged road surfaces" },
  { name: "Graffiti & Vandalism",    description: "Removal of graffiti and repair of vandalized public property" },
  { name: "Litter & Illegal Dumping",description: "Street cleaning services and reporting of illegal waste disposal" },
  { name: "Street Lighting",         description: "Faulty or missing street lights and public lighting issues" },
  { name: "Parking & Traffic",       description: "Parking violations, traffic congestion, and traffic management issues" }
]

problem_categories = categories.map { |cat| ProblemCategory.create!(cat) }

# Convenience references (1-indexed to match categories array above)
DRAINAGE    = 1
POTHOLES    = 2
GRAFFITI    = 3
LITTER      = 4
LIGHTING    = 5
PARKING     = 6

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
    website: "https://www.dublincity.ie/roads-and-traffic",
    council: dublin_city, categories: [DRAINAGE, POTHOLES]
  },
  {
    name: "Dublin City Council – Environment & Street Cleaning",
    description: "Street cleaning, litter removal, and graffiti removal in Dublin City",
    phone: "+353 1 222 3333", email: "environment@dublincity.ie",
    website: "https://www.dublincity.ie/environment",
    council: dublin_city, categories: [GRAFFITI, LITTER]
  },
  {
    name: "Dublin City Council – Public Lighting",
    description: "Street lighting maintenance and public lighting issues in Dublin City",
    phone: "+353 1 222 2222", email: "lighting@dublincity.ie",
    website: "https://www.dublincity.ie/roads-and-traffic/public-lighting",
    council: dublin_city, categories: [LIGHTING]
  },
  {
    name: "Dublin City Council – Parking & Traffic",
    description: "Parking enforcement, traffic management, and congestion issues in Dublin City",
    phone: "+353 1 602 2000", email: "parking@dublincity.ie",
    website: "https://www.dublincity.ie/roads-and-traffic/parking",
    council: dublin_city, categories: [PARKING]
  },

  # ── Cork City ─────────────────────────────────────────────────────────────
  {
    name: "Cork City Council – Roads & Environment",
    description: "Road maintenance, drainage, and environmental services for Cork City",
    phone: "+353 21 496 1000", email: "roads@corkcity.ie",
    website: "https://www.corkcity.ie/en/services/roads",
    council: cork_city, categories: [DRAINAGE, POTHOLES, GRAFFITI, LITTER, LIGHTING, PARKING]
  },

  # ── Galway City ───────────────────────────────────────────────────────────
  {
    name: "Galway City Council – Roads & Environment",
    description: "Road maintenance, drainage, and public services for Galway City",
    phone: "+353 91 536 400", email: "info@galwaycity.ie",
    website: "https://www.galwaycity.ie/services/roads",
    council: galway_city, categories: [DRAINAGE, POTHOLES, GRAFFITI, LITTER, LIGHTING, PARKING]
  },

  # ── Limerick ──────────────────────────────────────────────────────────────
  {
    name: "Limerick City & County Council – Roads & Environment",
    description: "Roads, drainage, and environmental services for Limerick",
    phone: "+353 61 556 000", email: "info@limerick.ie",
    website: "https://www.limerick.ie/council/services/roads",
    council: limerick, categories: [DRAINAGE, POTHOLES, GRAFFITI, LITTER, LIGHTING, PARKING]
  },

  # ── Waterford ─────────────────────────────────────────────────────────────
  {
    name: "Waterford City & County Council – Roads & Environment",
    description: "Roads, drainage, and environmental services for Waterford",
    phone: "+353 51 309 300", email: "info@waterfordcouncil.ie",
    website: "https://www.waterfordcouncil.ie/services/roads",
    council: waterford, categories: [DRAINAGE, POTHOLES, GRAFFITI, LITTER, LIGHTING, PARKING]
  },

  # ── South Dublin ──────────────────────────────────────────────────────────
  {
    name: "South Dublin County Council – Roads & Environment",
    description: "Roads, drainage, and environmental services for South Dublin County",
    phone: "+353 1 414 9000", email: "info@sdcc.ie",
    website: "https://www.sdcc.ie/en/services/roads-transportation-and-safety",
    council: south_dublin, categories: [DRAINAGE, POTHOLES, GRAFFITI, LITTER, LIGHTING, PARKING]
  },

  # ── Fingal ────────────────────────────────────────────────────────────────
  {
    name: "Fingal County Council – Roads & Environment",
    description: "Roads, drainage, and environmental services for Fingal (North County Dublin)",
    phone: "+353 1 890 5000", email: "info@fingal.ie",
    website: "https://www.fingal.ie/council/services/roads-and-transportation",
    council: fingal, categories: [DRAINAGE, POTHOLES, GRAFFITI, LITTER, LIGHTING, PARKING]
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

