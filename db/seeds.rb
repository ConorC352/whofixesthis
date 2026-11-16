# Clear existing data
ProblemCategory.destroy_all
Council.destroy_all
Agency.destroy_all
AgencyCategoryMapping.destroy_all

# Create Problem Categories
categories = [
  {
    name: "Drainage Issues",
    description: "Problems with surface water drainage, sewerage systems, and flooding"
  },
  {
    name: "Pothole & Road Damage",
    description: "Potholes, cracked pavements, and damaged road surfaces"
  },
  {
    name: "Graffiti & Vandalism",
    description: "Removal of graffiti and repair of vandalized public property"
  },
  {
    name: "Litter & Illegal Dumping",
    description: "Street cleaning services and reporting of illegal waste disposal"
  },
  {
    name: "Street Lighting",
    description: "Faulty or missing street lights and public lighting issues"
  },
  {
    name: "Parking & Traffic",
    description: "Parking violations, traffic congestion, and traffic management issues"
  }
]

problem_categories = categories.map do |cat|
  ProblemCategory.create!(name: cat[:name], description: cat[:description])
end

# Create Irish Councils
councils = [
  { name: "Dublin City Council", county: "Dublin", website: "https://www.dublincity.ie" },
  { name: "Cork City Council", county: "Cork", website: "https://www.corkcity.ie" },
  { name: "Galway City Council", county: "Galway", website: "https://www.galwaycity.ie" },
  { name: "Limerick City & County Council", county: "Limerick", website: "https://www.limerick.ie" },
  { name: "Waterford City & County Council", county: "Waterford", website: "https://www.waterfordcouncil.ie" },
  { name: "Dun Laoghaire-Rathdown County Council", county: "Dublin", website: "https://www.dlrcoco.ie" },
  { name: "Fingal County Council", county: "Dublin", website: "https://www.fingal.ie" },
  { name: "South Dublin County Council", county: "Dublin", website: "https://www.sdcc.ie" },
  { name: "Wicklow County Council", county: "Wicklow", website: "https://www.wicklowcoco.ie" },
  { name: "Kildare County Council", county: "Kildare", website: "https://www.kildarecoco.ie" },
  { name: "Wexford County Council", county: "Wexford", website: "https://www.wexfordcoco.ie" },
  { name: "Laois County Council", county: "Laois", website: "https://www.laois.ie" }
]

councils_created = councils.map do |council_data|
  Council.create!(name: council_data[:name], county: council_data[:county], website: council_data[:website])
end

# Create Agencies
agencies_data = [
  {
    name: "Dublin City Council - Roads & Traffic",
    description: "Responsible for road maintenance, traffic management, and pothole repairs in Dublin City",
    phone: "+353 1 222 2222",
    email: "roads@dublincity.ie",
    website: "https://www.dublincity.ie/services/roads-traffic",
    council_id: councils_created[0].id,
    categories: [1, 2]
  },
  {
    name: "Dublin City Council - Street Cleaning",
    description: "Handles street cleaning, litter removal, and public realm maintenance",
    phone: "+353 1 222 3333",
    email: "environment@dublincity.ie",
    website: "https://www.dublincity.ie/services/street-cleaning",
    council_id: councils_created[0].id,
    categories: [3, 4]
  },
  {
    name: "Cork City Council - Infrastructure",
    description: "Infrastructure and utilities management for Cork City",
    phone: "+353 21 496 1000",
    email: "info@corkcity.ie",
    website: "https://www.corkcity.ie",
    council_id: councils_created[1].id,
    categories: [1, 2, 5]
  },
  {
    name: "Galway City Council - Services",
    description: "Public services and facilities management for Galway City",
    phone: "+353 91 536 400",
    email: "info@galwaycity.ie",
    website: "https://www.galwaycity.ie",
    council_id: councils_created[2].id,
    categories: [1, 3, 4]
  },
  {
    name: "Limerick City & County Council",
    description: "Services and maintenance for Limerick City and County",
    phone: "+353 61 557 500",
    email: "info@limerick.ie",
    website: "https://www.limerick.ie",
    council_id: councils_created[3].id,
    categories: [2, 5, 6]
  },
  {
    name: "Waterford City & County Council",
    description: "Services and maintenance for Waterford City and County",
    phone: "+353 51 309 300",
    email: "info@waterfordcouncil.ie",
    website: "https://www.waterfordcouncil.ie",
    council_id: councils_created[4].id,
    categories: [1, 2, 4]
  },
  {
    name: "South Dublin County Council",
    description: "Local services for South Dublin County residents",
    phone: "+353 1 414 9000",
    email: "sdcc@sdcc.ie",
    website: "https://www.sdcc.ie",
    council_id: councils_created[8].id,
    categories: [3, 5, 6]
  },
  {
    name: "An Post Waste & Recycling",
    description: "National waste management and recycling service provider",
    phone: "+353 1 408 3333",
    email: "waste@anpost.ie",
    website: "https://www.anpost.ie",
    council_id: councils_created[0].id,
    categories: [4]
  }
]

agencies = agencies_data.map do |agency_data|
  categories = agency_data.delete(:categories)
  agency = Agency.create!(agency_data)

  categories.each do |cat_id|
    AgencyCategoryMapping.create!(
      agency_id: agency.id,
      problem_category_id: cat_id
    )
  end

  agency
end

puts "✓ Created #{ProblemCategory.count} problem categories"
puts "✓ Created #{Council.count} Irish councils"
puts "✓ Created #{Agency.count} agencies"
puts "✓ Created #{AgencyCategoryMapping.count} category mappings"
